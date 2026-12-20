const surveyproFrame = document.querySelector("#surveypro-frame");
const surveyproShell = document.querySelector("#surveypro-frame-shell");
const surveyproStatus = document.querySelector("#surveypro-status");
const surveyproLoadingText = document.querySelector("#surveypro-loading-indicator span:last-child");

const loadingTimer = window.setTimeout(() => {
    surveyproLoadingText.textContent = "Still loading… You can open the application in a separate tab.";
    surveyproStatus.textContent = "SurveyPro is taking longer than expected to load. Open the application in a separate tab if needed.";
}, 18000);

surveyproFrame.addEventListener("load", () => {
    window.clearTimeout(loadingTimer);
    surveyproShell.classList.remove("is-loading");
    surveyproShell.setAttribute("aria-busy", "false");
    surveyproStatus.textContent = "The SurveyPro application responded. Follow any access-code prompt shown in the application.";
});
