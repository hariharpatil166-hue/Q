package com.fasterxml.jackson.core.io.doubleparser;

import kotlin.UByte;

/* JADX INFO: loaded from: classes.dex */
abstract class AbstractJavaFloatingPointBitsFromByteArray extends AbstractFloatValueParser {
    abstract long nan();

    abstract long negativeInfinity();

    abstract long positiveInfinity();

    abstract long valueOfFloatLiteral(byte[] bArr, int i, int i2, boolean z, long j, int i3, boolean z2, int i4);

    abstract long valueOfHexLiteral(byte[] bArr, int i, int i2, boolean z, long j, int i3, boolean z2, int i4);

    AbstractJavaFloatingPointBitsFromByteArray() {
    }

    private static int skipWhitespace(byte[] bArr, int i, int i2) {
        while (i < i2 && (bArr[i] & UByte.MAX_VALUE) <= 32) {
            i++;
        }
        return i;
    }

    private long parseDecFloatLiteral(byte[] bArr, int i, int i2, int i3, boolean z, boolean z2) {
        int i4;
        int i5;
        int i6;
        int i7;
        long j;
        boolean z3;
        int i8;
        int iTryToParseFourDigits;
        int i9 = -1;
        int i10 = i;
        long j2 = 0;
        byte b = 0;
        boolean z4 = false;
        while (true) {
            if (i10 >= i3) {
                break;
            }
            b = bArr[i10];
            if (!FastDoubleSwar.isDigit(b)) {
                if (b != 46) {
                    break;
                }
                z4 |= i9 >= 0;
                int i11 = i10;
                while (i11 < i3 - 4 && (iTryToParseFourDigits = FastDoubleSwar.tryToParseFourDigits(bArr, i11 + 1)) >= 0) {
                    j2 = (j2 * 10000) + ((long) iTryToParseFourDigits);
                    i11 += 4;
                }
                int i12 = i10;
                i10 = i11;
                i9 = i12;
            } else {
                j2 = ((j2 * 10) + ((long) b)) - 48;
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
        if ((b | 32) == 101) {
            i6 = i10 + 1;
            byte bCharAt = charAt(bArr, i6, i3);
            boolean z5 = bCharAt == 45;
            if (z5 || bCharAt == 43) {
                i6 = i10 + 2;
                bCharAt = charAt(bArr, i6, i3);
            }
            boolean z6 = z4 | (!FastDoubleSwar.isDigit(bCharAt));
            int i13 = 0;
            do {
                if (i13 < 1024) {
                    i13 = ((i13 * 10) + bCharAt) - 48;
                }
                i6++;
                bCharAt = charAt(bArr, i6, i3);
            } while (FastDoubleSwar.isDigit(bCharAt));
            if (z5) {
                i13 = -i13;
            }
            i4 += i13;
            z4 = z6;
            int i14 = i13;
            b = bCharAt;
            i7 = i14;
        } else {
            i6 = i10;
            i7 = 0;
        }
        if ((b | 34) == 102) {
            i6++;
        }
        int iSkipWhitespace = skipWhitespace(bArr, i6, i3);
        if (z4 || iSkipWhitespace < i3 || (!z2 && i5 == 0)) {
            throw new NumberFormatException(AbstractNumberParser.SYNTAX_ERROR);
        }
        if (i5 > 19) {
            int i15 = i;
            int i16 = 0;
            long j3 = 0;
            while (i15 < i10) {
                byte b2 = bArr[i15];
                if (b2 != 46) {
                    if (Long.compare(j3 ^ Long.MIN_VALUE, 1000000000000000000L ^ Long.MIN_VALUE) >= 0) {
                        break;
                    }
                    j3 = ((j3 * 10) + ((long) b2)) - 48;
                } else {
                    i16++;
                }
                i15++;
            }
            i8 = (i9 - i15) + i16 + i7;
            j = j3;
            z3 = i15 < i10;
        } else {
            j = j2;
            z3 = false;
            i8 = 0;
        }
        return valueOfFloatLiteral(bArr, i2, i3, z, j, i4, z3, i8);
    }

    public long parseFloatingPointLiteral(byte[] bArr, int i, int i2) {
        int i3;
        int iCheckBounds = checkBounds(bArr.length, i, i2);
        int iSkipWhitespace = skipWhitespace(bArr, i, iCheckBounds);
        if (iSkipWhitespace == iCheckBounds) {
            throw new NumberFormatException(AbstractNumberParser.SYNTAX_ERROR);
        }
        byte bCharAt = bArr[iSkipWhitespace];
        boolean z = bCharAt == 45;
        if ((z || bCharAt == 43) && (bCharAt = charAt(bArr, (iSkipWhitespace = iSkipWhitespace + 1), iCheckBounds)) == 0) {
            throw new NumberFormatException(AbstractNumberParser.SYNTAX_ERROR);
        }
        if (bCharAt >= 73) {
            return parseNaNOrInfinity(bArr, iSkipWhitespace, iCheckBounds, z);
        }
        boolean z2 = bCharAt == 48;
        if (z2) {
            int i4 = iSkipWhitespace + 1;
            if ((charAt(bArr, i4, iCheckBounds) | 32) == 120) {
                return parseHexFloatingPointLiteral(bArr, iSkipWhitespace + 2, i, iCheckBounds, z);
            }
            i3 = i4;
        } else {
            i3 = iSkipWhitespace;
        }
        return parseDecFloatLiteral(bArr, i3, i, iCheckBounds, z, z2);
    }

    private long parseHexFloatingPointLiteral(byte[] bArr, int i, int i2, int i3, boolean z) {
        int i4;
        int iMin;
        int i5;
        int i6;
        int i7;
        boolean z2;
        int i8 = -1;
        int i9 = i;
        long j = 0;
        byte b = 0;
        boolean z3 = false;
        while (true) {
            if (i9 >= i3) {
                break;
            }
            b = bArr[i9];
            int iLookupHex = lookupHex(b);
            if (iLookupHex < 0) {
                if (iLookupHex != -4) {
                    break;
                }
                z3 |= i8 >= 0;
                i8 = i9;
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
        boolean z4 = (b | 32) == 112;
        if (z4) {
            i5 = i9 + 1;
            byte bCharAt = charAt(bArr, i5, i3);
            boolean z5 = bCharAt == 45;
            if (z5 || bCharAt == 43) {
                i5 = i9 + 2;
                bCharAt = charAt(bArr, i5, i3);
            }
            boolean z6 = z3 | (!FastDoubleSwar.isDigit(bCharAt));
            int i10 = 0;
            do {
                if (i10 < 1024) {
                    i10 = ((i10 * 10) + bCharAt) - 48;
                }
                i5++;
                bCharAt = charAt(bArr, i5, i3);
            } while (FastDoubleSwar.isDigit(bCharAt));
            if (z5) {
                i10 = -i10;
            }
            iMin += i10;
            z3 = z6;
            int i11 = i10;
            b = bCharAt;
            i6 = i11;
        } else {
            i5 = i9;
            i6 = 0;
        }
        if ((b | 34) == 102) {
            i5++;
        }
        int iSkipWhitespace = skipWhitespace(bArr, i5, i3);
        if (z3 || iSkipWhitespace < i3 || i4 == 0 || !z4) {
            throw new NumberFormatException(AbstractNumberParser.SYNTAX_ERROR);
        }
        if (i4 > 16) {
            int i12 = i;
            int i13 = 0;
            j = 0;
            while (i12 < i9) {
                int iLookupHex2 = lookupHex(bArr[i12]);
                if (iLookupHex2 < 0) {
                    i13++;
                } else {
                    if (Long.compare(j ^ Long.MIN_VALUE, 1000000000000000000L ^ Long.MIN_VALUE) >= 0) {
                        break;
                    }
                    j = (j << 4) | ((long) iLookupHex2);
                }
                i12++;
            }
            z2 = i12 < i9;
            int i14 = i13;
            iSkipWhitespace = i12;
            i7 = i14;
        } else {
            i7 = 0;
            z2 = false;
        }
        return valueOfHexLiteral(bArr, i2, i3, z, j, iMin, z2, (((i8 - iSkipWhitespace) + i7) * 4) + i6);
    }

    private long parseNaNOrInfinity(byte[] bArr, int i, int i2, boolean z) {
        if (bArr[i] == 78) {
            int i3 = i + 2;
            if (i3 < i2 && bArr[i + 1] == 97 && bArr[i3] == 78 && skipWhitespace(bArr, i + 3, i2) == i2) {
                return nan();
            }
        } else if (i + 7 < i2 && FastDoubleSwar.readLongLE(bArr, i) == 8751735898823355977L && skipWhitespace(bArr, i + 8, i2) == i2) {
            return z ? negativeInfinity() : positiveInfinity();
        }
        throw new NumberFormatException(AbstractNumberParser.SYNTAX_ERROR);
    }
}
