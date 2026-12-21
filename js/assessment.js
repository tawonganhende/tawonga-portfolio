import { supabase } from './supabase-client.js';
import { isSupabaseConfigured } from './supabase-config.js';

const state = {
  session: null,
  profile: null,
  assessments: [],
  assignments: [],
  activeAssignment: null,
  activeAssessment: null,
  submission: null,
  saveTimer: null,
};

const $ = (id) => document.getElementById(id);

function setStatus(message, type = 'info') {
  const status = $('app-status');
  status.textContent = message || '';
  status.dataset.type = type;
}

function setAuthStatus(message, type = 'info') {
  const status = $('auth-status');
  status.textContent = message || '';
  status.dataset.type = type;
}

function escapeHtml(value) {
  return String(value ?? '')
    .replaceAll('&', '&amp;')
    .replaceAll('<', '&lt;')
    .replaceAll('>', '&gt;')
    .replaceAll('"', '&quot;')
    .replaceAll("'", '&#039;');
}

function demoAssessment() {
  return {
    id: 'assessment-001',
    title: 'Assessment 001 – Hexadecimal Number Systems',
    subject: 'Computer Science',
    examination_board: 'Cambridge IGCSE',
    syllabus_code: '0478',
    topic: 'Data Representation',
    subtopic: 'Hexadecimal number systems',
    instructions: 'Answer all questions. Show your working wherever required. Complete the assessment independently.',
    suggested_duration_minutes: 60,
    total_marks: 40,
    mode: 'homework',
    status: 'draft',
    content: {
      sections: [
        { title: 'Section A – Understanding hexadecimal (5 marks)', questions: [
          { id: 'a1', prompt: 'State the base of the hexadecimal number system.', marks: 1, type: 'short_answer' },
          { id: 'a2', prompt: 'State the denary value of hexadecimal E.', marks: 1, type: 'short_answer' },
          { id: 'a3', prompt: 'Represent denary 13 as a hexadecimal digit.', marks: 1, type: 'short_answer' },
          { id: 'a4', prompt: 'State how many binary bits represent one hexadecimal digit.', marks: 1, type: 'short_answer' },
          { id: 'a5', prompt: 'State the largest denary value that can be represented using two hexadecimal digits.', marks: 1, type: 'short_answer' },
        ]},
        { title: 'Section B – Binary to hexadecimal (6 marks)', questions: [
          { id: 'b1', prompt: 'Convert 10110100 to hexadecimal. Show your grouping and working.', marks: 2, type: 'conversion' },
          { id: 'b2', prompt: 'Convert 11101001 to hexadecimal. Show your grouping and working.', marks: 2, type: 'conversion' },
          { id: 'b3', prompt: 'Convert 110101 to hexadecimal. Show your grouping and working.', marks: 2, type: 'conversion' },
        ]},
        { title: 'Section C – Hexadecimal to binary (6 marks)', questions: [
          { id: 'c1', prompt: 'Convert 7C to binary using four bits per hexadecimal digit.', marks: 2, type: 'conversion' },
          { id: 'c2', prompt: 'Convert A9 to binary using four bits per hexadecimal digit.', marks: 2, type: 'conversion' },
          { id: 'c3', prompt: 'Convert F2 to binary using four bits per hexadecimal digit.', marks: 2, type: 'conversion' },
        ]},
        { title: 'Section D – Hexadecimal to denary (6 marks)', questions: [
          { id: 'd1', prompt: 'Convert 3F to denary. Show all calculations.', marks: 2, type: 'conversion' },
          { id: 'd2', prompt: 'Convert B7 to denary. Show all calculations.', marks: 2, type: 'conversion' },
          { id: 'd3', prompt: 'Convert E4 to denary. Show all calculations.', marks: 2, type: 'conversion' },
        ]},
        { title: 'Section E – Denary to hexadecimal (9 marks)', questions: [
          { id: 'e1', prompt: 'Convert 78 to hexadecimal. Show repeated division or another valid method.', marks: 3, type: 'conversion' },
          { id: 'e2', prompt: 'Convert 173 to hexadecimal. Show repeated division or another valid method.', marks: 3, type: 'conversion' },
          { id: 'e3', prompt: 'Convert 249 to hexadecimal. Show repeated division or another valid method.', marks: 3, type: 'conversion' },
        ]},
        { title: 'Section F – Applications and theory (8 marks)', questions: [
          { id: 'f1', prompt: 'Explain two reasons why programmers use hexadecimal instead of binary.', marks: 4, type: 'long_answer' },
          { id: 'f2', prompt: 'State two real-world uses of hexadecimal.', marks: 2, type: 'short_answer' },
          { id: 'f3', prompt: 'Explain why a 48-bit MAC address can be represented using 12 hexadecimal digits.', marks: 2, type: 'long_answer' },
        ]},
      ],
    },
  };
}

async function signIn(event) {
  event.preventDefault();
  if (!isSupabaseConfigured()) {
    setAuthStatus('Supabase is not configured. The assessment service is unavailable.', 'error');
    return;
  }
  const data = new FormData(event.currentTarget);
  setAuthStatus('Signing in...');
  const { error } = await supabase.auth.signInWithPassword({
    email: data.get('email'),
    password: data.get('password'),
  });
  if (error) {
    setAuthStatus(error.message, 'error');
  }
}

async function signOut() {
  await supabase?.auth.signOut();
  window.location.reload();
}

async function loadSession() {
  if (!isSupabaseConfigured()) {
    $('auth-view').hidden = false;
    setAuthStatus('Supabase is not configured. Set the existing project values in js/supabase-config.js.', 'error');
    return;
  }

  const { data, error } = await supabase.auth.getSession();
  if (error) throw error;
  state.session = data.session;

  if (!state.session) {
    $('auth-view').hidden = false;
    return;
  }

  const { data: profile, error: profileError } = await supabase
    .from('profiles')
    .select('id,email,display_name,role')
    .eq('id', state.session.user.id)
    .single();

  if (profileError) throw profileError;
  state.profile = profile;
  $('auth-view').hidden = true;
  $('app-view').hidden = false;
  $('sign-out').hidden = false;
  $('role-label').textContent = profile.role === 'teacher' ? 'TEACHER DASHBOARD' : 'STUDENT DASHBOARD';
  $('app-title').textContent = profile.role === 'teacher' ? 'Assessment management' : 'My assessments';
  $('teacher-actions').hidden = profile.role !== 'teacher';
  await loadDashboard();
}

async function loadDashboard() {
  setStatus('Loading...');
  if (state.profile.role === 'teacher') {
    const { data, error } = await supabase
      .from('assessments')
      .select('id,title,subject,examination_board,syllabus_code,topic,total_marks,mode,status,created_at')
      .order('created_at', { ascending: false });
    if (error) throw error;
    state.assessments = data || [];
    renderTeacherDashboard();
  } else {
    const { data, error } = await supabase
      .from('assignments')
      .select('id,deadline,status,submission:submissions(submitted_at,released_at,marks_awarded),assessment:assessments(id,title,subject,examination_board,syllabus_code,topic,total_marks,mode,status,content,instructions,suggested_duration_minutes)')
      .eq('student_id', state.session.user.id)
      .order('created_at', { ascending: false });
    if (error) throw error;
    state.assignments = data || [];
    renderStudentDashboard();
  }
  setStatus('');
}

function renderTeacherDashboard() {
  $('list-heading').textContent = 'Assessments';
  const drafts = state.assessments.filter((item) => item.status === 'draft').length;
  const published = state.assessments.filter((item) => item.status === 'published').length;
  $('overview').innerHTML = [
    overviewCard(state.assessments.length, 'Total assessments'),
    overviewCard(drafts, 'Drafts'),
    overviewCard(published, 'Published'),
    overviewCard('—', 'Awaiting marking'),
  ].join('');

  $('assessment-list').innerHTML = state.assessments.length
    ? state.assessments.map((item) => `
      <article class="assessment-card">
        <span class="status-pill">${escapeHtml(item.status)}</span>
        <h3>${escapeHtml(item.title)}</h3>
        <p>${escapeHtml(item.subject)} · ${escapeHtml(item.syllabus_code || '')} · ${escapeHtml(item.topic || '')}</p>
        <p>${escapeHtml(item.total_marks)} marks · ${escapeHtml(item.mode)}</p>
        <div class="assessment-card-actions">
          <button class="button button-outline" type="button" data-edit-assessment="${item.id}">Edit</button>
          <button class="button button-primary" type="button" data-assign-assessment="${item.id}">Assign</button>
        </div>
      </article>
    `).join('')
    : '<p>No assessments yet. Create one or import structured JSON.</p>';
}

function renderStudentDashboard() {
  $('list-heading').textContent = 'Assigned work';
  const active = state.assignments.filter((item) => !item.submission?.[0]?.submitted_at).length;
  const submitted = state.assignments.filter((item) => item.submission?.[0]?.submitted_at && !item.submission?.[0]?.released_at).length;
  const marked = state.assignments.filter((item) => item.submission?.[0]?.released_at).length;
  $('overview').innerHTML = [
    overviewCard(active, 'Outstanding'),
    overviewCard(submitted, 'Submitted'),
    overviewCard(marked, 'Marked'),
    overviewCard(state.assignments.length, 'All assignments'),
  ].join('');

  $('assessment-list').innerHTML = state.assignments.length
    ? state.assignments.map((item) => `
      <article class="assessment-card">
        <span class="status-pill">${escapeHtml(getStudentAssignmentStatus(item))}</span>
        <h3>${escapeHtml(item.assessment?.title || 'Assessment')}</h3>
        <p>${escapeHtml(item.assessment?.topic || '')} · ${escapeHtml(item.assessment?.total_marks || 0)} marks</p>
        ${item.deadline ? `<p>Deadline: ${escapeHtml(new Date(item.deadline).toLocaleString())}</p>` : ''}
        <div class="assessment-card-actions">
          <button class="button button-primary" type="button" data-open-assignment="${item.id}">Open assessment</button>
        </div>
      </article>
    `).join('')
    : '<p>No assessments have been assigned to this account.</p>';
}

function overviewCard(value, label) {
  return `<article class="overview-card"><strong>${escapeHtml(value)}</strong><span>${escapeHtml(label)}</span></article>`;
}

function getStudentAssignmentStatus(item) {
  const submission = item.submission?.[0];
  if (submission?.released_at) return 'marked';
  if (submission?.submitted_at) return 'awaiting marking';
  if (item.status === 'returned') return 'returned for corrections';
  if (item.status === 'in_progress') return 'in progress';
  if (item.deadline && new Date(item.deadline).getTime() < Date.now()) return 'overdue';
  return 'not started';
}

function openBuilder(assessment = null) {
  $('dashboard-view').hidden = true;
  $('player-view').hidden = true;
  $('builder-view').hidden = false;
  const form = $('assessment-form');
  form.dataset.id = assessment?.id || '';
  form.elements.title.value = assessment?.title || '';
  form.elements.subject.value = assessment?.subject || 'Computer Science';
  form.elements.examination_board.value = assessment?.examination_board || 'Cambridge IGCSE';
  form.elements.syllabus_code.value = assessment?.syllabus_code || '0478';
  form.elements.topic.value = assessment?.topic || '';
  form.elements.subtopic.value = assessment?.subtopic || '';
  form.elements.mode.value = assessment?.mode || 'homework';
  form.elements.suggested_duration_minutes.value = assessment?.suggested_duration_minutes || '';
  form.elements.time_limit_minutes.value = assessment?.time_limit_minutes || '';
  form.elements.instructions.value = assessment?.instructions || '';
  form.elements.content.value = JSON.stringify(assessment?.content || { sections: [] }, null, 2);
  if (!assessment) form.elements.content.value = JSON.stringify(demoAssessment().content, null, 2);
}

function closeBuilder() {
  $('builder-view').hidden = true;
  $('dashboard-view').hidden = false;
  $('player-view').hidden = true;
}

function validateAssessmentImport(payload) {
  if (!payload || typeof payload !== 'object') throw new Error('The JSON root must be an object.');
  if (!payload.title) throw new Error('Assessment title is required.');
  if (!payload.content?.sections || !Array.isArray(payload.content.sections)) throw new Error('content.sections must be an array.');
  let total = 0;
  for (const section of payload.content.sections) {
    if (!section.title || !Array.isArray(section.questions)) throw new Error('Each section requires a title and questions array.');
    for (const question of section.questions) {
      if (!question.id || !question.prompt) throw new Error('Every question requires id and prompt.');
      if (!Number.isFinite(Number(question.marks))) throw new Error(`Question ${question.id} requires numeric marks.`);
      total += Number(question.marks);
    }
  }
  return { ...payload, total_marks: total };
}

async function saveAssessment(event) {
  event.preventDefault();
  const submitter = event.submitter;
  const form = event.currentTarget;
  const formData = new FormData(form);
  let content;
  try {
    content = JSON.parse(formData.get('content'));
  } catch {
    setStatus('The assessment JSON is invalid.', 'error');
    return;
  }

  let totalMarks = 0;
  if (!content.sections || !Array.isArray(content.sections)) {
    setStatus('Assessment JSON must contain a sections array.', 'error');
    return;
  }
  for (const section of content.sections) {
    if (!section.title || !Array.isArray(section.questions)) {
      setStatus('Each section needs a title and questions array.', 'error');
      return;
    }
    for (const question of section.questions) {
      if (!question.id || !question.prompt || !Number.isFinite(Number(question.marks))) {
        setStatus('Every question needs id, prompt and numeric marks.', 'error');
        return;
      }
      totalMarks += Number(question.marks);
    }
  }

  const payload = {
    title: formData.get('title').trim(),
    subject: formData.get('subject').trim(),
    examination_board: formData.get('examination_board').trim(),
    syllabus_code: formData.get('syllabus_code').trim(),
    topic: formData.get('topic').trim(),
    subtopic: formData.get('subtopic').trim(),
    instructions: formData.get('instructions').trim(),
    suggested_duration_minutes: formData.get('suggested_duration_minutes') ? Number(formData.get('suggested_duration_minutes')) : null,
    time_limit_minutes: formData.get('time_limit_minutes') ? Number(formData.get('time_limit_minutes')) : null,
    total_marks: totalMarks,
    mode: formData.get('mode'),
    status: submitter?.value || 'draft',
    content,
  };

  setStatus('Saving assessment...');
  const id = form.dataset.id;
  const query = id
    ? supabase.from('assessments').update(payload).eq('id', id).select('id').single()
    : supabase.from('assessments').insert(payload).select('id').single();
  const { error } = await query;
  if (error) {
    setStatus(error.message, 'error');
    return;
  }
  setStatus('Assessment saved.', 'success');
  closeBuilder();
  await loadDashboard();
}

async function openAssignment(id) {
  const assignment = state.assignments.find((item) => item.id === id);
  if (!assignment) return;
  state.activeAssignment = assignment;
  state.activeAssessment = assignment.assessment;

  const { data: submission, error } = await supabase
    .from('submissions')
    .select('id,answers,submitted_at,released_at,marks_awarded,teacher_feedback,annotations')
    .eq('assignment_id', id)
    .maybeSingle();
  if (error) throw error;
  state.submission = submission;

  if (!submission) {
    const { data: created, error: createError } = await supabase
      .from('submissions')
      .insert({ assignment_id: id, student_id: state.session.user.id, answers: {} })
      .select('id,answers,submitted_at,released_at,marks_awarded,teacher_feedback,annotations')
      .single();
    if (createError) throw createError;
    state.submission = created;
  }

  $('dashboard-view').hidden = true;
  $('builder-view').hidden = true;
  $('player-view').hidden = false;
  $('player-title').textContent = state.activeAssessment.title;
  $('player-topic').textContent = `${state.activeAssessment.subject} · ${state.activeAssessment.topic || ''} · ${state.activeAssessment.total_marks || 0} marks`;
  renderQuestions();
}

function renderQuestions() {
  const answers = state.submission?.answers || {};
  const sections = state.activeAssessment.content?.sections || [];
  let number = 0;
  $('question-list').innerHTML = sections.map((section) => `
    <section>
      <h2>${escapeHtml(section.title)}</h2>
      ${section.questions.map((question) => {
        number += 1;
        const answer = answers[question.id] || {};
        return `
          <article class="question-card" data-question="${escapeHtml(question.id)}">
            <div class="question-meta"><span>Question ${number}</span><span>${question.marks} mark${question.marks === 1 ? '' : 's'}</span></div>
            <h3>${escapeHtml(question.prompt)}</h3>
            <div class="question-answer">
              <label>Final answer
                <textarea data-answer="${escapeHtml(question.id)}" data-field="final" ${state.submission?.submitted_at ? 'readonly' : ''}>${escapeHtml(answer.final || '')}</textarea>
              </label>
              ${question.type === 'long_answer' ? '' : ''}
              <div class="working-grid">
                <label>Supporting working
                  <textarea data-answer="${escapeHtml(question.id)}" data-field="working" ${state.submission?.submitted_at ? 'readonly' : ''}>${escapeHtml(answer.working || '')}</textarea>
                </label>
                <label>Explanation or method
                  <textarea data-answer="${escapeHtml(question.id)}" data-field="explanation" ${state.submission?.submitted_at ? 'readonly' : ''}>${escapeHtml(answer.explanation || '')}</textarea>
                </label>
              </div>
            </div>
          </article>
        `;
      }).join('')}
    </section>
  `).join('');

  document.querySelectorAll('[data-answer]').forEach((field) => {
    field.addEventListener('input', queueSave);
  });
  $('submit-assessment').hidden = Boolean(state.submission?.submitted_at);
}

function queueSave() {
  const indicator = $('save-indicator');
  indicator.textContent = 'Saving...';
  indicator.dataset.error = 'false';
  clearTimeout(state.saveTimer);
  state.saveTimer = setTimeout(saveAnswers, 700);
}

async function saveAnswers() {
  if (!state.submission || state.submission.submitted_at) return;
  const answers = {};
  document.querySelectorAll('[data-answer]').forEach((field) => {
    const id = field.dataset.answer;
    answers[id] ||= {};
    answers[id][field.dataset.field] = field.value;
  });
  const { data, error } = await supabase
    .from('submissions')
    .update({ answers, updated_at: new Date().toISOString() })
    .eq('id', state.submission.id)
    .select('id,answers,submitted_at,released_at,marks_awarded,teacher_feedback,annotations')
    .single();
  if (error) {
    $('save-indicator').textContent = 'Save failed — keep this page open';
    $('save-indicator').dataset.error = 'true';
    setStatus(error.message, 'error');
    return;
  }
  state.submission = data;
  $('save-indicator').textContent = `Saved ${new Date().toLocaleTimeString()}`;
  $('save-indicator').dataset.error = 'false';
}

async function submitAssessment() {
  await saveAnswers();
  if (!window.confirm('Submit this assessment now? You will not be able to edit it unless the teacher returns it.')) return;
  const summary = buildSubmissionSummary();
  $('submission-summary').hidden = false;
  $('submission-summary').innerHTML = summary;
  const { data, error } = await supabase
    .from('submissions')
    .update({ submitted_at: new Date().toISOString() })
    .eq('id', state.submission.id)
    .select('id,answers,submitted_at,released_at,marks_awarded,teacher_feedback,annotations')
    .single();
  if (error) {
    setStatus(error.message, 'error');
    return;
  }
  state.submission = data;
  $('submit-assessment').hidden = true;
  document.querySelectorAll('[data-answer]').forEach((field) => { field.readOnly = true; });
  setStatus('Assessment submitted.', 'success');
}

function buildSubmissionSummary() {
  const sections = state.activeAssessment.content?.sections || [];
  let total = 0;
  let completed = 0;
  let unanswered = 0;
  const answers = state.submission?.answers || {};
  for (const section of sections) {
    for (const question of section.questions) {
      total += 1;
      if (answers[question.id]?.final?.trim()) completed += 1;
      else unanswered += 1;
    }
  }
  return `<strong>Submission summary</strong><ul><li>${total} questions</li><li>${completed} final answers provided</li><li>${unanswered} unanswered</li></ul>`;
}

async function assignAssessment(assessmentId) {
  const email = window.prompt('Student account email');
  if (!email) return;
  const deadlineValue = window.prompt('Optional deadline (YYYY-MM-DD)');
  let deadline = null;
  if (deadlineValue) {
    const parsed = new Date(`${deadlineValue}T23:59:59`);
    if (Number.isNaN(parsed.getTime())) {
      setStatus('Deadline must use YYYY-MM-DD.', 'error');
      return;
    }
    deadline = parsed.toISOString();
  }

  setStatus('Finding student account...');
  const { data: student, error: profileError } = await supabase
    .from('profiles')
    .select('id,email,role')
    .ilike('email', email.trim())
    .eq('role', 'student')
    .maybeSingle();
  if (profileError) {
    setStatus(profileError.message, 'error');
    return;
  }
  if (!student) {
    setStatus('No student account was found for that email.', 'error');
    return;
  }

  const { error } = await supabase.from('assignments').insert({
    assessment_id: assessmentId,
    student_id: student.id,
    deadline,
    status: 'assigned',
  });
  if (error) {
    setStatus(error.message, 'error');
    return;
  }
  setStatus(`Assessment assigned to ${student.email}.`, 'success');
}

async function handleImport(event) {
  event.preventDefault();
  let payload;
  try {
    payload = JSON.parse(new FormData(event.currentTarget).get('json'));
  } catch {
    setStatus('The imported JSON is invalid.', 'error');
    return;
  }
  try {
    const validated = validateAssessmentImport(payload);
    $('import-dialog').close();
    openBuilder({
      title: validated.title,
      subject: validated.subject || 'Computer Science',
      examination_board: validated.examination_board || 'Cambridge IGCSE',
      syllabus_code: validated.syllabus_code || '0478',
      topic: validated.topic || '',
      subtopic: validated.subtopic || '',
      instructions: validated.instructions || '',
      suggested_duration_minutes: validated.suggested_duration_minutes || null,
      time_limit_minutes: validated.time_limit_minutes || null,
      mode: validated.mode || 'homework',
      content: validated.content,
      total_marks: validated.total_marks,
    });
    setStatus('JSON validated. Review and publish the assessment.', 'success');
  } catch (error) {
    setStatus(error.message, 'error');
  }
}

async function init() {
  $('login-form').addEventListener('submit', signIn);
  $('sign-out').addEventListener('click', signOut);
  $('new-assessment-button').addEventListener('click', () => openBuilder());
  $('import-button').addEventListener('click', () => $('import-dialog').showModal());
  $('import-close').addEventListener('click', () => $('import-dialog').close());
  $('import-form').addEventListener('submit', handleImport);
  $('assessment-form').addEventListener('submit', saveAssessment);
  $('builder-back').addEventListener('click', closeBuilder);
  $('player-back').addEventListener('click', closeBuilder);
  $('submit-assessment').addEventListener('click', submitAssessment);

  document.addEventListener('click', async (event) => {
    const edit = event.target.closest('[data-edit-assessment]');
    const open = event.target.closest('[data-open-assignment]');
    const assign = event.target.closest('[data-assign-assessment]');
    if (assign) {
      await assignAssessment(assign.dataset.assignAssessment);
    }
    if (edit) {
      const id = edit.dataset.editAssessment;
      const { data, error } = await supabase
        .from('assessments')
        .select('id,title,subject,examination_board,syllabus_code,topic,subtopic,instructions,suggested_duration_minutes,time_limit_minutes,total_marks,mode,status,content')
        .eq('id', id)
        .single();
      if (error) setStatus(error.message, 'error');
      else openBuilder(data);
    }
    if (open) await openAssignment(open.dataset.openAssignment);
  });

  supabase?.auth.onAuthStateChange((_event, session) => {
    if (session && !state.session) loadSession().catch((error) => setStatus(error.message, 'error'));
  });

  try {
    await loadSession();
  } catch (error) {
    setStatus(error.message, 'error');
  }
}

document.addEventListener('DOMContentLoaded', init);
