package com.fasterxml.jackson.core.io.doubleparser;

import java.math.BigDecimal;
import java.math.BigInteger;
import java.util.NavigableMap;
import okhttp3.internal.http.HttpStatusCodesKt;

/* JADX INFO: loaded from: classes.dex */
final class JavaBigDecimalFromCharSequence extends AbstractBigDecimalParser {
    public BigDecimal parseBigDecimalString(CharSequence charSequence, int i, int i2) {
        long j;
        int i3;
        int i4;
        boolean z;
        int i5;
        long j2;
        int i6;
        long j3;
        int iTryToParseFourDigits;
        int i7 = i;
        try {
            int iCheckBounds = checkBounds(charSequence.length(), i7, i2);
            if (hasManyDigits(i2)) {
                return parseBigDecimalStringWithManyDigits(charSequence, i, i2);
            }
            char cCharAt = charAt(charSequence, i7, iCheckBounds);
            boolean z2 = cCharAt == '-';
            if (z2 || cCharAt == '+') {
                i7++;
                cCharAt = charAt(charSequence, i7, iCheckBounds);
                if (cCharAt == 0) {
                    throw new NumberFormatException(AbstractNumberParser.SYNTAX_ERROR);
                }
            }
            int i8 = i7;
            int i9 = -1;
            int i10 = i8;
            long j4 = 0;
            boolean z3 = false;
            while (i10 < iCheckBounds) {
                cCharAt = charSequence.charAt(i10);
                if (!FastDoubleSwar.isDigit(cCharAt)) {
                    if (cCharAt != '.') {
                        break;
                    }
                    z3 |= i9 >= 0;
                    int i11 = i10;
                    while (i11 < iCheckBounds - 4 && (iTryToParseFourDigits = FastDoubleSwar.tryToParseFourDigits(charSequence, i11 + 1)) >= 0) {
                        j4 = (j4 * 10000) + ((long) iTryToParseFourDigits);
                        i11 += 4;
                    }
                    int i12 = i10;
                    i10 = i11;
                    i9 = i12;
                } else {
                    j4 = ((j4 * 10) + ((long) cCharAt)) - 48;
                }
                i10++;
            }
            if (i9 < 0) {
                i4 = i10 - i8;
                i3 = i10;
                j = 0;
            } else {
                j = (i9 - i10) + 1;
                i3 = i9;
                i4 = (i10 - i8) - 1;
            }
            if ((cCharAt | ' ') == 101) {
                i6 = i10 + 1;
                char cCharAt2 = charAt(charSequence, i6, iCheckBounds);
                boolean z4 = cCharAt2 == '-';
                if (z4 || cCharAt2 == '+') {
                    i6 = i10 + 2;
                    cCharAt2 = charAt(charSequence, i6, iCheckBounds);
                }
                z3 |= !FastDoubleSwar.isDigit(cCharAt2);
                long j5 = 0;
                while (true) {
                    if (j5 < 2147483647L) {
                        j5 = ((j5 * 10) + ((long) cCharAt2)) - 48;
                    }
                    j3 = j5;
                    z = true;
                    i6++;
                    cCharAt2 = charAt(charSequence, i6, iCheckBounds);
                    if (!FastDoubleSwar.isDigit(cCharAt2)) {
                        break;
                    }
                    j5 = j3;
                    i8 = i8;
                    i3 = i3;
                }
                if (z4) {
                    j3 = -j3;
                }
                j2 = j + j3;
                i5 = i10;
            } else {
                i8 = i8;
                i3 = i3;
                z = true;
                i5 = iCheckBounds;
                j2 = j;
                i6 = i10;
            }
            if (i4 != 0) {
                z = false;
            }
            checkParsedBigDecimalBounds(z3 | z, i6, iCheckBounds, i4, j2);
            if (i4 < 19) {
                if (z2) {
                    j4 = -j4;
                }
                return new BigDecimal(j4).scaleByPowerOfTen((int) j2);
            }
            return valueOfBigDecimalString(charSequence, i8, i3, i3 + 1, i5, z2, (int) j2);
        } catch (ArithmeticException e) {
            NumberFormatException numberFormatException = new NumberFormatException(AbstractNumberParser.VALUE_EXCEEDS_LIMITS);
            numberFormatException.initCause(e);
            throw numberFormatException;
        }
    }

    BigDecimal parseBigDecimalStringWithManyDigits(CharSequence charSequence, int i, int i2) {
        int i3;
        int i4;
        int i5;
        long j;
        int i6;
        int i7;
        int i8;
        boolean z;
        int i9;
        long j2;
        int i10 = i;
        int i11 = i10 + i2;
        char cCharAt = charAt(charSequence, i10, i11);
        int i12 = 1;
        boolean z2 = cCharAt == '-';
        if ((z2 || cCharAt == '+') && (cCharAt = charAt(charSequence, (i10 = i10 + 1), i11)) == 0) {
            throw new NumberFormatException(AbstractNumberParser.SYNTAX_ERROR);
        }
        int i13 = i10;
        while (true) {
            i3 = i11 - 8;
            if (i13 >= i3 || !FastDoubleSwar.isEightZeroes(charSequence, i13)) {
                break;
            }
            i13 += 8;
        }
        while (i13 < i11 && charSequence.charAt(i13) == '0') {
            i13++;
        }
        int i14 = i13;
        while (i14 < i3 && FastDoubleSwar.isEightDigits(charSequence, i14)) {
            i14 += 8;
        }
        while (i14 < i11) {
            cCharAt = charSequence.charAt(i14);
            if (!FastDoubleSwar.isDigit(cCharAt)) {
                break;
            }
            i14++;
        }
        if (cCharAt == '.') {
            int i15 = i14 + 1;
            while (i15 < i3 && FastDoubleSwar.isEightZeroes(charSequence, i15)) {
                i15 += 8;
            }
            while (i15 < i11 && charSequence.charAt(i15) == '0') {
                i15++;
            }
            int i16 = i15;
            while (i16 < i3 && FastDoubleSwar.isEightDigits(charSequence, i16)) {
                i16 += 8;
            }
            while (i16 < i11) {
                cCharAt = charSequence.charAt(i16);
                if (!FastDoubleSwar.isDigit(cCharAt)) {
                    break;
                }
                i16++;
            }
            i5 = i15;
            i4 = i14;
            i14 = i16;
        } else {
            i4 = -1;
            i5 = -1;
        }
        if (i4 < 0) {
            i6 = i14 - i13;
            i5 = i14;
            i4 = i5;
            j = 0;
        } else {
            j = (i4 - i14) + 1;
            i6 = i13 == i4 ? i14 - i5 : (i14 - i13) - 1;
        }
        if ((cCharAt | ' ') == 101) {
            int i17 = i14 + 1;
            char cCharAt2 = charAt(charSequence, i17, i11);
            boolean z3 = cCharAt2 == '-';
            if (z3 || cCharAt2 == '+') {
                i17 = i14 + 2;
                cCharAt2 = charAt(charSequence, i17, i11);
            }
            z = !FastDoubleSwar.isDigit(cCharAt2);
            long j3 = 0;
            while (true) {
                if (j3 < 2147483647L) {
                    j2 = ((j3 * 10) + ((long) cCharAt2)) - 48;
                    i9 = 1;
                } else {
                    i9 = i12;
                    j2 = j3;
                }
                i17 += i9;
                i7 = i11;
                char cCharAt3 = charAt(charSequence, i17, i7);
                if (!FastDoubleSwar.isDigit(cCharAt3)) {
                    break;
                }
                long j4 = j2;
                i11 = i7;
                cCharAt2 = cCharAt3;
                i12 = 1;
                j3 = j4;
            }
            if (z3) {
                j2 = -j2;
            }
            j += j2;
            i8 = i17;
        } else {
            i7 = i11;
            i8 = i14;
            z = false;
            i14 = i7;
        }
        checkParsedBigDecimalBounds(z | (i10 == i4 && i4 == i14), i8, i7, i6, j);
        return valueOfBigDecimalString(charSequence, i13, i4, i5, i14, z2, (int) j);
    }

    BigDecimal valueOfBigDecimalString(CharSequence charSequence, int i, int i2, int i3, int i4, boolean z, int i5) {
        BigInteger bigIntegerNegate;
        BigInteger digitsIterative;
        int i6 = (i4 - i2) - 1;
        int i7 = i4 - i3;
        int i8 = i2 - i;
        NavigableMap<Integer, BigInteger> navigableMapCreatePowersOfTenFloor16Map = null;
        if (i8 <= 0) {
            bigIntegerNegate = BigInteger.ZERO;
        } else if (i8 > 400) {
            navigableMapCreatePowersOfTenFloor16Map = FastIntegerMath.createPowersOfTenFloor16Map();
            FastIntegerMath.fillPowersOfNFloor16Recursive(navigableMapCreatePowersOfTenFloor16Map, i, i2);
            bigIntegerNegate = ParseDigitsTaskCharSequence.parseDigitsRecursive(charSequence, i, i2, navigableMapCreatePowersOfTenFloor16Map, HttpStatusCodesKt.HTTP_BAD_REQUEST);
        } else {
            bigIntegerNegate = ParseDigitsTaskCharSequence.parseDigitsIterative(charSequence, i, i2);
        }
        if (i6 > 0) {
            if (i7 > 400) {
                if (navigableMapCreatePowersOfTenFloor16Map == null) {
                    navigableMapCreatePowersOfTenFloor16Map = FastIntegerMath.createPowersOfTenFloor16Map();
                }
                FastIntegerMath.fillPowersOfNFloor16Recursive(navigableMapCreatePowersOfTenFloor16Map, i3, i4);
                digitsIterative = ParseDigitsTaskCharSequence.parseDigitsRecursive(charSequence, i3, i4, navigableMapCreatePowersOfTenFloor16Map, HttpStatusCodesKt.HTTP_BAD_REQUEST);
            } else {
                digitsIterative = ParseDigitsTaskCharSequence.parseDigitsIterative(charSequence, i3, i4);
            }
            if (bigIntegerNegate.signum() != 0) {
                digitsIterative = FftMultiplier.multiply(bigIntegerNegate, FastIntegerMath.computePowerOfTen(navigableMapCreatePowersOfTenFloor16Map, i6)).add(digitsIterative);
            }
            bigIntegerNegate = digitsIterative;
        }
        if (z) {
            bigIntegerNegate = bigIntegerNegate.negate();
        }
        return new BigDecimal(bigIntegerNegate, -i5);
    }
}
