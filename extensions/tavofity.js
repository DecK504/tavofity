// Tavofity: extensión para Spicetify
(function Tavofity() {
  if (!Spicetify?.showNotification || !Spicetify?.Keyboard) {
    setTimeout(Tavofity, 300);
    return;
  }

  const KEY = "tavofity:compact";
  const aplicar = (on) => document.body.classList.toggle("tavofity-compact", on);

  aplicar(localStorage.getItem(KEY) === "1");

  Spicetify.Keyboard.registerShortcut(
    { key: "t", ctrl: true, alt: true },
    () => {
      const on = !document.body.classList.contains("tavofity-compact");
      aplicar(on);
      localStorage.setItem(KEY, on ? "1" : "0");
      Spicetify.showNotification(on ? "Tavofity: modo compacto" : "Tavofity: modo normal");
    }
  );

  Spicetify.showNotification("Tavofity activo (Ctrl+Alt+T = modo compacto)");
})();
