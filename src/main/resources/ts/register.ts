const form = document.querySelector('form') as HTMLFormElement;

form.addEventListener('submit', (event) => {
    event.preventDefault();

    const elems = Array.from(form.elements) as HTMLInputElement[];
    const bodyObj = elems.reduce((acc: Record<string, string>, curr) => {
        if (curr.name && curr.value) {
            acc[curr.name] = curr.value
        }
        return acc;
    }, {});
    const body = JSON.stringify(bodyObj);

    
    fetch('/register', {method: 'POST', body })
});
