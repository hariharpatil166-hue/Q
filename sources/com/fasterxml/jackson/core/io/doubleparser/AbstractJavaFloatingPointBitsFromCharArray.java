package com.fasterxml.jackson.core.io.doubleparser;

import androidx.constraintlayout.solver.widgets.analyzer.BasicMeasure;

/* JADX INFO: loaded from: classes.dex */
abstract class AbstractJavaFloatingPointBitsFromCharArray extends AbstractFloatValueParser {
    private static final boolean CONDITIONAL_COMPILATION_PARSE_EIGHT_HEX_DIGITS = true;

    abstract long nan();

    abstract long negativeInfinity();

    abstract long positiveInfinity();

    abstract long valueOfFloatLiteral(char[] cArr, int i, int i2, boolean z, long j, int i3, boolean z2, int i4);

    abstract long valueOfHexLiteral(char[] cArr, int i, int i2, boolean z, long j, int i3, boolean z2, int i4);

    AbstractJavaFloatingPointBitsFromCharArray() {
    }

    private static int skipWhitespace(char[] cArr, int i, int i2) {
        while (i < i2 && cArr[i] <= ' ') {
            i++;
        }
        return i;
    }

    private long parseDecFloatLiteral(char[] cArr, int i, int i2, int i3, boolean z, boolean z2) {
        int i4;
        int i5;
        int i6;
        int i7;
        long j;
        boolean z3;
        int i8;
        int iMin = Math.min(i3 - 4, BasicMeasure.EXACTLY);
        int i9 = -1;
        int i10 = i;
        long j2 = 0;
        char cCharAt = 0;
        boolean z4 = false;
        while (i10 < i3) {
            cCharAt = cArr[i10];
            if (!FastDoubleSwar.isDigit(cCharAt)) {
                if (cCharAt != '.') {
                    break;
                }
                z4 |= i9 >= 0;
                int i11 = i10;
                while (i11 < iMin) {
                    int iTryToParseFourDigits = FastDoubleSwar.tryToParseFourDigits(cArr, i11 + 1);
                    if (iTryToParseFourDigits < 0) {
                        break;
                    }
                    j2 = (j2 * 10000) + ((long) iTryToParseFourDigits);
                    i11 += 4;
                }
                int i12 = i10;
                i10 = i11;
                i9 = i12;
            } else {
                j2 = ((j2 * 10) + ((long) cCharAt)) - 48;
            }
            i10++;
        }
        if (i9 < 0) {
            i4 = i10 - i;
            i9 = i10;
            i5 = 0;
        } else {
            i4 = (i10 - i) - 1;
            i5 = (i9 - i10) + 1;
        }
        if ((cCharAt | ' ') == 101) {
            i6 = i10 + 1;
            cCharAt = charAt(cArr, i6, i3);
            boolean z5 = cCharAt == '-';
            if (z5 || cCharAt == '+') {
                i6 = i10 + 2;
                cCharAt = charAt(cArr, i6, i3);
            }
            boolean zIsDigit = (FastDoubleSwar.isDigit(cCharAt) ^ CONDITIONAL_COMPILATION_PARSE_EIGHT_HEX_DIGITS) | z4;
            int i13 = 0;
            do {
                if (i13 < 1024) {
                    i13 = ((i13 * 10) + cCharAt) - 48;
                }
                i6++;
                cCharAt = charAt(cArr, i6, i3);
            } while (FastDoubleSwar.isDigit(cCharAt));
            if (z5) {
                i13 = -i13;
            }
            i5 += i13;
            i7 = i13;
            z4 = zIsDigit;
        } else {
            i6 = i10;
            i7 = 0;
        }
        if ((cCharAt | '\"') == 102) {
            i6++;
        }
        int iSkipWhitespace = skipWhitespace(cArr, i6, i3);
        if (z4 || iSkipWhitespace < i3 || (!z2 && i4 == 0)) {
            throw new NumberFormatException(AbstractNumberParser.SYNTAX_ERROR);
        }
        if (i4 > 19) {
            int i14 = i;
            int i15 = 0;
            long j3 = 0;
            while (i14 < i10) {
                char c = cArr[i14];
                if (c != '.') {
                    if (Long.compare(j3 ^ Long.MIN_VALUE, 1000000000000000000L ^ Long.MIN_VALUE) >= 0) {
                        break;
                    }
                    j3 = ((j3 * 10) + ((long) c)) - 48;
                } else {
                    i15++;
                }
                i14++;
            }
            j = j3;
            z3 = i14 < i10;
            i8 = (i9 - i14) + i15 + i7;
        } else {
            j = j2;
            z3 = false;
            i8 = 0;
        }
        return valueOfFloatLiteral(cArr, i2, i3, z, j, i5, z3, i8);
    }

    public long parseFloatingPointLiteral(char[] cArr, int i, int i2) {
        int i3;
        int iCheckBounds = checkBounds(cArr.length, i, i2);
        int iSkipWhitespace = skipWhitespace(cArr, i, iCheckBounds);
        if (iSkipWhitespace == iCheckBounds) {
            throw new NumberFormatException(AbstractNumberParser.SYNTAX_ERROR);
        }
        char cCharAt = cArr[iSkipWhitespace];
        boolean z = cCharAt == '-';
        if ((z || cCharAt == '+') && (cCharAt = charAt(cArr, (iSkipWhitespace = iSkipWhitespace + 1), iCheckBounds)) == 0) {
            throw new NumberFormatException(AbstractNumberParser.SYNTAX_ERROR);
        }
        if (cCharAt >= 'I') {
            return parseNaNOrInfinity(cArr, iSkipWhitespace, iCheckBounds, z);
        }
        boolean z2 = cCharAt == '0';
        if (z2) {
            int i4 = iSkipWhitespace + 1;
            if ((charAt(cArr, i4, iCheckBounds) | ' ') == 120) {
                return parseHexFloatLiteral(cArr, iSkipWhitespace + 2, i, iCheckBounds, z);
            }
            i3 = i4;
        } else {
            i3 = iSkipWhitespace;
        }
        return parseDecFloatLiteral(cArr, i3, i, iCheckBounds, z, z2);
    }

    private long parseHexFloatLiteral(char[] cArr, int i, int i2, int i3, boolean z) {
        int i4;
        int iMin;
        boolean z2;
        int i5;
        int i6;
        long j;
        boolean z3;
        int i7;
        int i8 = -1;
        int i9 = i;
        long j2 = 0;
        char cCharAt = 0;
        boolean z4 = false;
        while (i9 < i3) {
            cCharAt = cArr[i9];
            int iLookupHex = lookupHex(cCharAt);
            if (iLookupHex < 0) {
                if (iLookupHex != -4) {
                    break;
                }
                z4 |= i8 >= 0;
                int i10 = i9;
                while (i10 < i3 - 8) {
                    long jTryToParseEightHexDigits = tryToParseEightHexDigits(cArr, i10 + 1);
                    if (jTryToParseEightHexDigits < 0) {
                        break;
                    }
                    j2 = (j2 << 32) + jTryToParseEightHexDigits;
                    i10 += 8;
                }
                int i11 = i9;
                i9 = i10;
                i8 = i11;
            } else {
                j2 = (j2 << 4) | ((long) iLookupHex);
            }
            i9++;
        }
        if (i8 < 0) {
            i4 = i9 - i;
            i8 = i9;
            iMin = 0;
        } else {
            i4 = (i9 - i) - 1;
            iMin = Math.min((i8 - i9) + 1, 1024) * 4;
        }
        boolean z5 = (cCharAt | ' ') == 112;
        if (z5) {
            i5 = i9 + 1;
            cCharAt = charAt(cArr, i5, i3);
            boolean z6 = cCharAt == '-';
            if (z6 || cCharAt == '+') {
                i5 = i9 + 2;
                cCharAt = charAt(cArr, i5, i3);
            }
            boolean zIsDigit = (FastDoubleSwar.isDigit(cCharAt) ^ CONDITIONAL_COMPILATION_PARSE_EIGHT_HEX_DIGITS) | z4;
            int i12 = 0;
            do {
                if (i12 < 1024) {
                    i12 = ((i12 * 10) + cCharAt) - 48;
                }
                z2 = CONDITIONAL_COMPILATION_PARSE_EIGHT_HEX_DIGITS;
                i5++;
                cCharAt = charAt(cArr, i5, i3);
            } while (FastDoubleSwar.isDigit(cCharAt));
            if (z6) {
                i12 = -i12;
            }
            iMin += i12;
            i6 = i12;
            z4 = zIsDigit;
        } else {
            z2 = true;
            i5 = i9;
            i6 = 0;
        }
        char c = cCharAt;
        int i13 = iMin;
        if ((c | '\"') == 102) {
            i5++;
        }
        int iSkipWhitespace = skipWhitespace(cArr, i5, i3);
        if (z4 || iSkipWhitespace < i3 || i4 == 0 || !z5) {
            throw new NumberFormatException(AbstractNumberParser.SYNTAX_ERROR);
        }
        if (i4 > 16) {
            iSkipWhitespace = i;
            long j3 = 0;
            int i14 = 0;
            while (iSkipWhitespace < i9) {
                int iLookupHex2 = lookupHex(cArr[iSkipWhitespace]);
                if (iLookupHex2 < 0) {
                    i14++;
                } else {
                    if (Long.compare(j3 ^ Long.MIN_VALUE, 1000000000000000000L ^ Long.MIN_VALUE) >= 0) {
                        break;
                    }
                    j3 = (j3 << 4) | ((long) iLookupHex2);
                }
                iSkipWhitespace++;
            }
            j = j3;
            z3 = iSkipWhitespace < i9 ? z2 : false;
            i7 = i14;
        } else {
            j = j2;
            z3 = false;
            i7 = 0;
        }
        return valueOfHexLiteral(cArr, i2, i3, z, j, i13, z3, (((i8 - iSkipWhitespace) + i7) * 4) + i6);
    }

    private long parseNaNOrInfinity(char[] cArr, int i, int i2, boolean z) {
        char c = cArr[i];
        if (c == 'N') {
            int i3 = i + 2;
            if (i3 < i2 && cArr[i + 1] == 'a' && cArr[i3] == 'N' && skipWhitespace(cArr, i + 3, i2) == i2) {
                return nan();
            }
        } else {
            int i4 = i + 7;
            if (i4 < i2 && c == 'I' && cArr[i + 1] == 'n' && cArr[i + 2] == 'f' && cArr[i + 3] == 'i' && cArr[i + 4] == 'n' && cArr[i + 5] == 'i' && cArr[i + 6] == 't' && cArr[i4] == 'y' && skipWhitespace(cArr, i + 8, i2) == i2) {
                return z ? negativeInfinity() : positiveInfinity();
            }
        }
        throw new NumberFormatException(AbstractNumberParser.SYNTAX_ERROR);
    }

    private long tryToParseEightHexDigits(char[] cArr, int i) {
        return FastDoubleSwar.tryToParseEightHexDigits(cArr, i);
    }
}
