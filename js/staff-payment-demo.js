const demoPage = document.querySelector(".demo-content");
const demoFrame = document.querySelector("#salary-demo-frame");
const demoShell = document.querySelector("#demo-frame-shell");
const demoStatus = document.querySelector("#demo-status");
const demoLoading = document.querySelector("#demo-loading-indicator");
const fullscreenButton = document.querySelector("#demo-fullscreen-button");
const applicationUrl = demoPage.dataset.applicationUrl;

document.querySelector("#application-link").href = applicationUrl;
document.querySelector("#fallback-application-link").href = applicationUrl;
demoFrame.src = applicationUrl;

const loadingTimer = window.setTimeout(() => {
    demoLoading.querySelector("span:last-child").textContent = "Still waiting for the application. It may require sign-in or block embedding.";
    demoStatus.textContent = "The demonstration is taking longer than expected. Use the direct link if it remains blank.";
}, 15000);

demoFrame.addEventListener("load", () => {
    window.clearTimeout(loadingTimer);
    demoShell.classList.remove("is-loading");
    demoShell.setAttribute("aria-busy", "false");
    demoStatus.textContent = "The embedded page responded. Apps Script may still show a sign-in or access error; use the direct link if needed.";
});

if (!document.fullscreenEnabled || typeof demoShell.requestFullscreen !== "function") {
    fullscreenButton.hidden = true;
} else {
    fullscreenButton.addEventListener("click", async () => {
        try {
            if (document.fullscreenElement === demoShell) {
                await document.exitFullscreen();
            } else {
                await demoShell.requestFullscreen();
            }
        } catch (error) {
            demoStatus.textContent = "Full-screen view is unavailable in this browser. You can open the application in a new tab.";
        }
    });

    document.addEventListener("fullscreenchange", () => {
        fullscreenButton.textContent = document.fullscreenElement === demoShell ? "Exit full screen" : "Full screen";
    });
}
