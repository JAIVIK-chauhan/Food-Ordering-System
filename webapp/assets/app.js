document.addEventListener("DOMContentLoaded", function () {
    if (window.AOS) {
        window.AOS.init({
            duration: 650,
            once: true,
            offset: 30
        });
    }

    var cards = Array.prototype.slice.call(document.querySelectorAll(".card"));
    cards.forEach(function (card, i) {
        card.style.animationDelay = (i * 70) + "ms";
    });

    if (!("IntersectionObserver" in window)) {
        cards.forEach(function (card) { card.classList.add("reveal"); });
        return;
    }

    var observer = new IntersectionObserver(function (entries) {
        entries.forEach(function (entry) {
            if (entry.isIntersecting) {
                entry.target.classList.add("reveal");
                observer.unobserve(entry.target);
            }
        });
    }, { threshold: 0.14 });

    cards.forEach(function (card) { observer.observe(card); });

    if (window.gsap) {
        window.gsap.from(".hero-title", { y: 18, opacity: 0, duration: 0.6, ease: "power2.out" });
        window.gsap.from(".subtitle", { y: 14, opacity: 0, duration: 0.7, delay: 0.1, ease: "power2.out" });
    }

    var searchInput = document.getElementById("menuSearch");
    var noResultsMsg = document.getElementById("noResultsMsg");
    if (searchInput) {
        searchInput.addEventListener("input", function () {
            var q = searchInput.value.trim().toLowerCase();
            var cardsList = Array.prototype.slice.call(document.querySelectorAll(".food-card"));
            var visibleCount = 0;

            cardsList.forEach(function (card) {
                var name = card.getAttribute("data-name") || "";
                var show = name.indexOf(q) !== -1;
                card.style.display = show ? "" : "none";
                if (show) visibleCount++;
            });

            if (noResultsMsg) {
                noResultsMsg.classList.toggle("d-none", visibleCount > 0);
            }
        });
    }

    var statNumbers = Array.prototype.slice.call(document.querySelectorAll(".stat-number[data-count]"));
    statNumbers.forEach(function (el) {
        var target = parseInt(el.getAttribute("data-count"), 10);
        if (isNaN(target)) {
            return;
        }
        var duration = 1100;
        var start = 0;
        var startTime = null;
        function tick(timestamp) {
            if (!startTime) startTime = timestamp;
            var progress = Math.min((timestamp - startTime) / duration, 1);
            var value = Math.floor(start + (target - start) * progress);
            el.textContent = value;
            if (progress < 1) {
                window.requestAnimationFrame(tick);
            }
        }
        window.requestAnimationFrame(tick);
    });
});
