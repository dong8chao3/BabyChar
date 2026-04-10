
export class AudioFiles {

  public shengMu = [
    'b','p','m','f','d','t','n','l',
    'g','k','h','j','q','x',
    'zh','ch','sh','r',
    'z','c','s','y','w',
  ];

  public yunMu = [
    'a', 'o', 'e', 'i', 'u', 'ü',
    'ai', 'ei', 'ui', 'ao', 'ou', 'iu',
    'ie', 'üe', 'er', 'an', 'en', 'in', 'un', 'ün',
    'ang', 'eng', 'ing', 'ong',
  ];

  public upper = [
    'A','B','C','D','E','F','G','H',
    'I','J','K','L','M','N','O','P',
    'Q','R','S','T','U','V','W','X',
    'Y','Z',
  ];

  public lower = [
    'a','b','c','d','e','f','g','h',
    'i','j','k','l','m','n','o','p',
    'q','r','s','t','u','v','w','x',
    'y','z',
  ];

  private  randomLetter(letters: string[]): string {
    const randomIndex = Math.floor(Math.random() * letters.length);
    return letters[randomIndex];
  }

  public randomShengMu(): string {
    return this.randomLetter(this.shengMu);
  }

  public randomYunMu(): string {
    return this.randomLetter(this.yunMu);
  }

  public randomUpper(): string {
    return this.randomLetter(this.upper);
  }

  public randomLower(): string {
    return this.randomLetter(this.lower);
  }
}