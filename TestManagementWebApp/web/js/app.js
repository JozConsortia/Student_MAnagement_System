document.addEventListener("DOMContentLoaded", () => {

    console.log("Student Management System Loaded");

    // Confirm form submission
    const forms = document.querySelectorAll("form");

    forms.forEach(form => {
        form.addEventListener("submit", (e) => {

            const confirmed = confirm("Are you sure you want to submit?");

            if(!confirmed){
                e.preventDefault();
            }
        });
    });

});