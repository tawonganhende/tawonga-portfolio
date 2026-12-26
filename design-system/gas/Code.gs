function doGet() {
  return HtmlService.createTemplateFromFile('index')
    .evaluate()
    .setTitle('TDS Apps Script Design System Reference');
}

function include(filename) {
  return HtmlService.createHtmlOutputFromFile(filename).getContent();
}

function getReferenceStatus() {
  return {
    message: 'Apps Script server call completed.',
    updatedAt: new Date().toISOString()
  };
}
