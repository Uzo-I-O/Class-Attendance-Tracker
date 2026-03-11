export function generatePin(length: number = 6): string {
    let pin = '';
    const digits = '0123456789';
    for (let i = 0; i < length; i++) {
        pin += digits[Math.floor(Math.random() * 10)];
    }
    return pin;
}