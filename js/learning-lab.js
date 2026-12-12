const frameShell = document.querySelector("#lab-frame-shell");
const labFrame = document.querySelector("#lab-frame");
const status = document.querySelector("#lab-status");
const fullscreenButton = document.querySelector("#fullscreen-button");

let loadNoticeTimer = window.setTimeout(() => {
    status.textContent = "The lab is taking longer than expected. You can open it directly in a new tab.";
}, 12000);

labFrame.addEventListener("load", () => {
    window.clearTimeout(loadNoticeTimer);
    frameShell.classList.remove("is-loading");
    frameShell.setAttribute("aria-busy", "false");
    status.textContent = "The lab frame has responded. If you see a sign-in or error page, open the lab directly in a new tab.";
});

if (!document.fullscreenEnabled || typeof frameShell.requestFullscreen !== "function") {
    fullscreenButton.hidden = true;
} else {
    fullscreenButton.addEventListener("click", async () => {
        try {
            if (document.fullscreenElement === frameShell) {
                await document.exitFullscreen();
            } else {
                await frameShell.requestFullscreen();
            }
        } catch (error) {
            status.textContent = "Expanded view is unavailable in this browser. You can open the lab directly in a new tab.";
        }
    });

    document.addEventListener("fullscreenchange", () => {
        fullscreenButton.textContent = document.fullscreenElement === frameShell ? "Exit expanded view" : "Expanded view";
    });
}
