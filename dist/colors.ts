/**
 * Xtransfer App Color Tokens
 * Source: Figma「Color 颜色」— fileKey Ae9GhgyjlmHzTxxZr3WlTB, node 1:94
 */

export const xtColors = {
  brand: {
    primary: '#FF7A00',
    primaryBg: '#FFF2E5',
    scale: {
      100: '#FF7A00',
      90: '#FF871A',
      80: '#FF9533',
      70: '#FFA24D',
      60: '#FFAF66',
      50: '#FFBD80',
      40: '#FFCA99',
      30: '#FFD7B3',
      20: '#FFE5CC',
      10: '#FFF2E5',
    },
    gradient: {
      primary: 'linear-gradient(90deg, #FF9533 0%, #FF7A00 100%)',
    },
  },
  functional: {
    info: '#0092FF',
    infoBg: '#E5F4FF',
    warning: '#FFA800',
    warningBg: '#FFF6E5',
    error: '#FF4D4D',
    errorBg: '#FFEDED',
    success: '#00CC6F',
    successBg: '#E5FAF1',
    gradient: {
      info: 'linear-gradient(90deg, #33B3FF 0%, #0092FF 100%)',
      error: 'linear-gradient(90deg, #FF8080 0%, #FF4D4D 100%)',
    },
  },
  text: {
    primary: '#222222',
    secondary: '#666666',
    tertiary: '#999999',
    disabled: '#CCCCCC',
    inverse: '#FFFFFF',
  },
  surface: {
    divider: '#E2E2E2',
    bg: '#F5F5F5',
    bgList: '#F9F9F9',
    white: '#FFFFFF',
  },
} as const;

export type XtColorToken = typeof xtColors;
