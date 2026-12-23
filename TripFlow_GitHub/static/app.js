// Kiçik rahatlıqlar. Bu fayl olmasa da sayt işləyir.

// Dəvət linkini bir kliklə kopyalamaq
const invite = document.querySelector("#invite");
if (invite && navigator.clipboard) {
  const button = document.createElement("button");
  button.type = "button";
  button.className = "quiet";
  button.textContent = "Kopyala";
  button.addEventListener("click", async () => {
    await navigator.clipboard.writeText(invite.value);
    button.textContent = "Kopyalandı";
    setTimeout(() => { button.textContent = "Kopyala"; }, 2500);
  });
  invite.after(button);
}

// Düyməyə iki dəfə basanda forma iki dəfə göndərilməsin
document.addEventListener("submit", (event) => {
  if (!event.defaultPrevented && event.submitter) event.submitter.classList.add("busy");
});
// Brauzerdə "geri" basanda düymə yenidən işləsin
window.addEventListener("pageshow", () => {
  document.querySelectorAll(".busy").forEach((b) => b.classList.remove("busy"));
});
