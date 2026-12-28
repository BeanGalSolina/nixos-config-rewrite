// first line must be comment
Services.obs.addObserver({
	observe(subject, topic) {
		if (topic != "chrome-document-global-created") return;
		if (!subject.location.href.startsWith("about:preferences")) return;

		const observer = new subject.MutationObserver(() => {
			let promo = subject.document.querySelector("moz-promo#isDefaultPane p.message");

			if (promo && promo.message) {
				promo.innerText = promo.innerText + " Good girl.";
				observer.disconnect();
			}
		});

		observer.observe(subject.document, {
			childList: true,
			subtree: true
		});
	}
}, "chrome-document-global-created");

