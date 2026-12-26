package com.fasterxml.jackson.core.io.doubleparser;

/* JADX INFO: loaded from: classes.dex */
abstract class AbstractJavaFloatingPointBitsFromCharSequence extends AbstractFloatValueParser {
    abstract long nan();

    abstract long negativeInfinity();

    abstract long positiveInfinity();

    abstract long valueOfFloatLiteral(CharSequence charSequence, int i, int i2, boolean z, long j, int i3, boolean z2, int i4);

    abstract long valueOfHexLiteral(CharSequence charSequence, int i, int i2, boolean z, long j, int i3, boolean z2, int i4);

    AbstractJavaFloatingPointBitsFromCharSequence() {
    }

    private static int skipWhitespace(CharSequence charSequence, int i, int i2) {
        while (i < i2 && charSequence.charAt(i) <= ' ') {
            i++;
        }
        return i;
    }

    private long parseDecFloatLiteral(CharSequence charSequence, int i, int i2, int i3, boolean z, boolean z2) {
        int i4;
        int i5;
        int i6;
        int i7;
        long j;
        boolean z3;
        int i8;
        int i9 = -1;
        int i10 = i;
        long j2 = 0;
        char cCharAt = 0;
        boolean z4 = false;
        while (true) {
            if (i10 >= i3) {
                break;
            }
            cCharAt = charSequence.charAt(i10);
            if (!FastDoubleSwar.isDigit(cCharAt)) {
                if (cCharAt != '.') {
                    break;
                }
                z4 |= i9 >= 0;
                i9 = i10;
            } else {
                j2 = ((j2 * 10) + ((long) cCharAt)) - 48;
            }
            i10++;
        }
        if (i9 < 0) {
            i5 = i10 - i;
            i9 = i10;
            i4 = 0;
        } else {
            i4 = (i9 - i10) + 1;
            i5 = (i10 - i) - 1;
        }
        if ((cCharAt | ' ') == 101) {
            i6 = i10 + 1;
            char cCharAt2 = charAt(charSequence, i6, i3);
            boolean z5 = cCharAt2 == '-';
            if (z5 || cCharAt2 == '+') {
                i6 = i10 + 2;
                cCharAt2 = charAt(charSequence, i6, i3);
            }
            boolean z6 = z4 | (!FastDoubleSwar.isDigit(cCharAt2));
            int i11 = 0;
            do {
                if (i11 < 1024) {
                    i11 = ((i11 * 10) + cCharAt2) - 48;
                }
                i6++;
                cCharAt2 = charAt(charSequence, i6, i3);
            } while (FastDoubleSwar.isDigit(cCharAt2));
            if (z5) {
                i11 = -i11;
            }
            i4 += i11;
            z4 = z6;
            int i12 = i11;
            cCharAt = cCharAt2;
            i7 = i12;
        } else {
            i6 = i10;
            i7 = 0;
        }
        if ((cCharAt | '\"') == 102) {
            i6++;
        }
        int iSkipWhitespace = skipWhitespace(charSequence, i6, i3);
        if (z4 || iSkipWhitespace < i3 || (!z2 && i5 == 0)) {
            throw new NumberFormatException(AbstractNumberParser.SYNTAX_ERROR);
        }
        if (i5 > 19) {
            int i13 = i;
            int i14 = 0;
            long j3 = 0;
            while (i13 < i10) {
                char cCharAt3 = charSequence.charAt(i13);
                if (cCharAt3 != '.') {
                    if (Long.compare(j3 ^ Long.MIN_VALUE, 1000000000000000000L ^ Long.MIN_VALUE) >= 0) {
                        break;
                    }
                    j3 = ((j3 * 10) + ((long) cCharAt3)) - 48;
                } else {
                    i14++;
                }
                i13++;
            }
            i8 = (i9 - i13) + i14 + i7;
            j = j3;
            z3 = i13 < i10;
        } else {
            j = j2;
            z3 = false;
            i8 = 0;
        }
        return valueOfFloatLiteral(charSequence, i2, i3, z, j, i4, z3, i8);
    }

    public final long parseFloatingPointLiteral(CharSequence charSequence, int i, int i2) {
        int i3;
        int iCheckBounds = checkBounds(charSequence.length(), i, i2);
        int iSkipWhitespace = skipWhitespace(charSequence, i, iCheckBounds);
        if (iSkipWhitespace == iCheckBounds) {
            throw new NumberFormatException(AbstractNumberParser.SYNTAX_ERROR);
        }
        char cCharAt = charSequence.charAt(iSkipWhitespace);
        boolean z = cCharAt == '-';
        if ((z || cCharAt == '+') && (cCharAt = charAt(charSequence, (iSkipWhitespace = iSkipWhitespace + 1), iCheckBounds)) == 0) {
            throw new NumberFormatException(AbstractNumberParser.SYNTAX_ERROR);
        }
        if (cCharAt >= 'I') {
            return parseNaNOrInfinity(charSequence, iSkipWhitespace, iCheckBounds, z);
        }
        boolean z2 = cCharAt == '0';
        if (z2) {
            int i4 = iSkipWhitespace + 1;
            if ((charAt(charSequence, i4, iCheckBounds) | ' ') == 120) {
                return parseHexFloatLiteral(charSequence, iSkipWhitespace + 2, i, iCheckBounds, z);
            }
            i3 = i4;
        } else {
            i3 = iSkipWhitespace;
        }
        return parseDecFloatLiteral(charSequence, i3, i, iCheckBounds, z, z2);
    }

    private long parseHexFloatLiteral(CharSequence charSequence, int i, int i2, int i3, boolean z) {
        int i4;
        int iMin;
        int i5;
        int i6;
        int i7;
        boolean z2;
        int i8 = -1;
        int i9 = i;
        long j = 0;
        char cCharAt = 0;
        boolean z3 = false;
        while (true) {
            if (i9 >= i3) {
                break;
            }
            cCharAt = charSequence.charAt(i9);
            int iLookupHex = lookupHex(cCharAt);
            if (iLookupHex < 0) {
                if (iLookupHex != -4) {
                    break;
                }
                z3 |= i8 >= 0;
                int i10 = i9;
                while (i10 < i3 - 8) {
                    long jTryToParseEightHexDigits = FastDoubleSwar.tryToParseEightHexDigits(charSequence, i10 + 1);
                    if (jTryToParseEightHexDigits < 0) {
                        break;
                    }
                    j = (j << 32) + jTryToParseEightHexDigits;
                    i10 += 8;
                }
                int i11 = i9;
                i9 = i10;
                i8 = i11;
            } else {
                j = (j << 4) | ((long) iLookupHex);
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
        boolean z4 = (cCharAt | ' ') == 112;
        if (z4) {
            i5 = i9 + 1;
            char cCharAt2 = charAt(charSequence, i5, i3);
            boolean z5 = cCharAt2 == '-';
            if (z5 || cCharAt2 == '+') {
                i5 = i9 + 2;
                cCharAt2 = charAt(charSequence, i5, i3);
            }
            boolean z6 = z3 | (!FastDoubleSwar.isDigit(cCharAt2));
            int i12 = 0;
            do {
                if (i12 < 1024) {
                    i12 = ((i12 * 10) + cCharAt2) - 48;
                }
                i5++;
                cCharAt2 = charAt(charSequence, i5, i3);
            } while (FastDoubleSwar.isDigit(cCharAt2));
            if (z5) {
                i12 = -i12;
            }
            iMin += i12;
            z3 = z6;
            int i13 = i12;
            cCharAt = cCharAt2;
            i6 = i13;
        } else {
            i5 = i9;
            i6 = 0;
        }
        if ((cCharAt | '\"') == 102) {
            i5++;
        }
        int iSkipWhitespace = skipWhitespace(charSequence, i5, i3);
        if (z3 || iSkipWhitespace < i3 || i4 == 0 || !z4) {
            throw new NumberFormatException(AbstractNumberParser.SYNTAX_ERROR);
        }
        if (i4 > 16) {
            int i14 = i;
            int i15 = 0;
            j = 0;
            while (i14 < i9) {
                int iLookupHex2 = lookupHex(charSequence.charAt(i14));
                if (iLookupHex2 < 0) {
                    i15++;
                } else {
                    if (Long.compare(j ^ Long.MIN_VALUE, 1000000000000000000L ^ Long.MIN_VALUE) >= 0) {
                        break;
                    }
                    j = (j << 4) | ((long) iLookupHex2);
                }
                i14++;
            }
            z2 = i14 < i9;
            int i16 = i15;
            iSkipWhitespace = i14;
            i7 = i16;
        } else {
            i7 = 0;
            z2 = false;
        }
        return valueOfHexLiteral(charSequence, i2, i3, z, j, iMin, z2, (((i8 - iSkipWhitespace) + i7) * 4) + i6);
    }

    private long parseNaNOrInfinity(CharSequence charSequence, int i, int i2, boolean z) {
        if (charSequence.charAt(i) == 'N') {
            int i3 = i + 2;
            if (i3 < i2 && charSequence.charAt(i + 1) == 'a' && charSequence.charAt(i3) == 'N' && skipWhitespace(charSequence, i + 3, i2) == i2) {
                return nan();
            }
        } else {
            int i4 = i + 7;
            if (i4 < i2 && charSequence.charAt(i) == 'I' && charSequence.charAt(i + 1) == 'n' && charSequence.charAt(i + 2) == 'f' && charSequence.charAt(i + 3) == 'i' && charSequence.charAt(i + 4) == 'n' && charSequence.charAt(i + 5) == 'i' && charSequence.charAt(i + 6) == 't' && charSequence.charAt(i4) == 'y' && skipWhitespace(charSequence, i + 8, i2) == i2) {
                return z ? negativeInfinity() : positiveInfinity();
            }
        }
        throw new NumberFormatException(AbstractNumberParser.SYNTAX_ERROR);
    }
}
