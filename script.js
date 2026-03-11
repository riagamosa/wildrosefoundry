// countdown
document.addEventListener("DOMContentLoaded", () => {
    const countdown = document.getElementById("countdown");
    if (!countdown) return;

        function updateTime() {
            const now = new Date();
            const xmas = new Date(now.getFullYear(), 11, 25);
            let tillXmas = xmas - now;
            

            if (tillXmas < 0) {
                xmas = new Date(now.getFullYear() + 1, 11, 25);
                tillXmas = xmas - now;
            }
        const daysLeft = Math.ceil(tillXmas / (1000 * 60 * 60 * 24));
        countdown.innerHTML = daysLeft;
    }

    updateTime();

    setTimeout(function() {
        updateTime();
    }, 1000);
});

// carousel
document.addEventListener("DOMContentLoaded", () => {
    const carousel = document.getElementById("carousel");
    const container = document.getElementById("container");

    if (carousel && container ) {
        const images = carousel.querySelectorAll("li");
        const slideNavigator = document.createElement("ol");

        images.forEach((image, index) => {
            const listitem = document.createElement("li");
            const button = document.createElement("button");
            listitem.appendChild(button);
            slideNavigator.appendChild(listitem);
        });

        container.appendChild(slideNavigator);

        slideNavigator.addEventListener("click", (e) => {

            if (e.target.nodeName == "BUTTON") {
                const pos = Array.from(slideNavigator.children).indexOf(e.target.parentElement);
                images[pos].scrollIntoView({ behavior: "smooth", block:"end", inline: "nearest" });
            };
        });
    };
});

// variants

document.addEventListener("DOMContentLoaded", () => {
    const mainImage = document.getElementById("mainimage");
    const thumbs = document.querySelectorAll(".varthumb");

    const varIdField = document.getElementById("variant_id");
    const varNameField = document.getElementById("variant_name");
    const varImageField = document.getElementById("variant_image");

    thumbs.forEach(thumb => {
        thumb.addEventListener("click", function() {
            const newSrc = this.dataset.varImg;
            const varId = this.dataset.varId;
            const varName = this.dataset.varName;

            if (!newSrc) return;

            mainImage.src = newSrc;
            mainImage.alt = this.alt;

            // update hidden forms
            if(varIdField) varIdField.value = varId;
            if(varNameField) varNameField.value = varName;
            if(varImageField) varImageField.value = newSrc;
            
            console.log(`Variant clicked: $id=${varId}, name=${varName}, image=${newSrc}`);
        });
    });
});


