package org.jsoup.select;

import java.util.ArrayList;
import java.util.List;
import java.util.regex.Matcher;
import java.util.regex.Pattern;
import kotlin.text.Typography;
import org.jsoup.helper.Validate;
import org.jsoup.internal.Normalizer;
import org.jsoup.internal.StringUtil;
import org.jsoup.parser.TokenQueue;

/* JADX INFO: loaded from: classes2.dex */
public class QueryParser {
    static final /* synthetic */ boolean $assertionsDisabled = false;
    private final List<Evaluator> evals = new ArrayList();
    private final String query;
    private final TokenQueue tq;
    private static final char[] Combinators = {',', Typography.greater, '+', '~', ' '};
    private static final String[] AttributeEvals = {"=", "!=", "^=", "$=", "*=", "~="};
    private static final Pattern NTH_AB = Pattern.compile("(([+-])?(\\d+)?)n(\\s*([+-])?\\s*\\d+)?", 2);
    private static final Pattern NTH_B = Pattern.compile("([+-])?(\\d+)");

    private QueryParser(String str) {
        Validate.notEmpty(str);
        String strTrim = str.trim();
        this.query = strTrim;
        this.tq = new TokenQueue(strTrim);
    }

    public static Evaluator parse(String str) {
        try {
            return new QueryParser(str).parse();
        } catch (IllegalArgumentException e) {
            throw new Selector.SelectorParseException(e.getMessage());
        }
    }

    Evaluator parse() {
        this.tq.consumeWhitespace();
        if (this.tq.matchesAny(Combinators)) {
            this.evals.add(new StructuralEvaluator.Root());
            combinator(this.tq.consume());
        } else {
            this.evals.add(consumeEvaluator());
        }
        while (!this.tq.isEmpty()) {
            boolean zConsumeWhitespace = this.tq.consumeWhitespace();
            if (this.tq.matchesAny(Combinators)) {
                combinator(this.tq.consume());
            } else if (zConsumeWhitespace) {
                combinator(' ');
            } else {
                this.evals.add(consumeEvaluator());
            }
        }
        if (this.evals.size() == 1) {
            return this.evals.get(0);
        }
        return new CombiningEvaluator.And(this.evals);
    }

    /* JADX WARN: Code duplicated, block: B:12:0x0046  */
    /* JADX WARN: Code duplicated, block: B:14:0x004a  */
    /* JADX WARN: Code duplicated, block: B:16:0x004e  */
    /* JADX WARN: Code duplicated, block: B:18:0x0052 A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:19:0x0054  */
    /* JADX WARN: Code duplicated, block: B:21:0x0058  */
    /* JADX WARN: Code duplicated, block: B:22:0x005b  */
    /* JADX WARN: Code duplicated, block: B:24:0x0068  */
    /* JADX WARN: Code duplicated, block: B:26:0x0078  */
    /* JADX WARN: Code duplicated, block: B:27:0x0089  */
    /* JADX WARN: Code duplicated, block: B:28:0x009a  */
    /* JADX WARN: Code duplicated, block: B:30:0x009e  */
    /* JADX WARN: Code duplicated, block: B:31:0x00a1  */
    /* JADX WARN: Code duplicated, block: B:33:0x00ab  */
    /* JADX WARN: Code duplicated, block: B:36:0x00be  */
    /* JADX WARN: Code duplicated, block: B:37:0x00c5  */
    private void combinator(char c) {
        Evaluator and;
        Evaluator evaluator;
        boolean z;
        CombiningEvaluator.And and2;
        Evaluator evaluator2;
        Evaluator evaluator3;
        StructuralEvaluator.ImmediateParentRun immediateParentRun;
        CombiningEvaluator.Or or;
        this.tq.consumeWhitespace();
        Evaluator evaluator4 = parse(consumeSubQuery());
        if (this.evals.size() == 1) {
            and = this.evals.get(0);
            if ((and instanceof CombiningEvaluator.Or) && c != ',') {
                z = true;
                evaluator = and;
                and = ((CombiningEvaluator.Or) and).rightMostEvaluator();
            }
            this.evals.clear();
            if (c != ' ') {
                and2 = new CombiningEvaluator.And(new StructuralEvaluator.Parent(and), evaluator4);
            } else {
                if (c != '>') {
                    if (and instanceof StructuralEvaluator.ImmediateParentRun) {
                        immediateParentRun = (StructuralEvaluator.ImmediateParentRun) and;
                    } else {
                        immediateParentRun = new StructuralEvaluator.ImmediateParentRun(and);
                    }
                    immediateParentRun.add(evaluator4);
                    evaluator2 = immediateParentRun;
                } else if (c != '~') {
                    and2 = new CombiningEvaluator.And(new StructuralEvaluator.PreviousSibling(and), evaluator4);
                } else if (c != '+') {
                    and2 = new CombiningEvaluator.And(new StructuralEvaluator.ImmediatePreviousSibling(and), evaluator4);
                } else if (c == ',') {
                    if (and instanceof CombiningEvaluator.Or) {
                        or = (CombiningEvaluator.Or) and;
                    } else {
                        CombiningEvaluator.Or or2 = new CombiningEvaluator.Or();
                        or2.add(and);
                        or = or2;
                    }
                    or.add(evaluator4);
                    evaluator2 = or;
                } else {
                    throw new Selector.SelectorParseException("Unknown combinator '%s'", Character.valueOf(c));
                }
                if (z) {
                    ((CombiningEvaluator.Or) evaluator).replaceRightMostEvaluator(evaluator2);
                    evaluator3 = evaluator;
                } else {
                    evaluator3 = evaluator2;
                }
                this.evals.add(evaluator3);
            }
            evaluator2 = and2;
            if (z) {
                ((CombiningEvaluator.Or) evaluator).replaceRightMostEvaluator(evaluator2);
                evaluator3 = evaluator;
            } else {
                evaluator3 = evaluator2;
            }
            this.evals.add(evaluator3);
        }
        and = new CombiningEvaluator.And(this.evals);
        evaluator = and;
        z = false;
        this.evals.clear();
        if (c != ' ') {
            and2 = new CombiningEvaluator.And(new StructuralEvaluator.Parent(and), evaluator4);
        } else {
            if (c != '>') {
                if (and instanceof StructuralEvaluator.ImmediateParentRun) {
                    immediateParentRun = (StructuralEvaluator.ImmediateParentRun) and;
                } else {
                    immediateParentRun = new StructuralEvaluator.ImmediateParentRun(and);
                }
                immediateParentRun.add(evaluator4);
                evaluator2 = immediateParentRun;
            } else if (c != '~') {
                and2 = new CombiningEvaluator.And(new StructuralEvaluator.PreviousSibling(and), evaluator4);
            } else if (c != '+') {
                and2 = new CombiningEvaluator.And(new StructuralEvaluator.ImmediatePreviousSibling(and), evaluator4);
            } else if (c == ',') {
                if (and instanceof CombiningEvaluator.Or) {
                    or = (CombiningEvaluator.Or) and;
                } else {
                    CombiningEvaluator.Or or3 = new CombiningEvaluator.Or();
                    or3.add(and);
                    or = or3;
                }
                or.add(evaluator4);
                evaluator2 = or;
            } else {
                throw new Selector.SelectorParseException("Unknown combinator '%s'", Character.valueOf(c));
            }
            if (z) {
                ((CombiningEvaluator.Or) evaluator).replaceRightMostEvaluator(evaluator2);
                evaluator3 = evaluator;
            } else {
                evaluator3 = evaluator2;
            }
            this.evals.add(evaluator3);
        }
        evaluator2 = and2;
        if (z) {
            ((CombiningEvaluator.Or) evaluator).replaceRightMostEvaluator(evaluator2);
            evaluator3 = evaluator;
        } else {
            evaluator3 = evaluator2;
        }
        this.evals.add(evaluator3);
    }

    private String consumeSubQuery() {
        StringBuilder sbBorrowBuilder = StringUtil.borrowBuilder();
        boolean z = false;
        while (!this.tq.isEmpty()) {
            if (!this.tq.matchesAny(Combinators)) {
                if (this.tq.matches("(")) {
                    sbBorrowBuilder.append("(").append(this.tq.chompBalanced('(', ')')).append(")");
                } else if (this.tq.matches("[")) {
                    sbBorrowBuilder.append("[").append(this.tq.chompBalanced('[', ']')).append("]");
                } else {
                    sbBorrowBuilder.append(this.tq.consume());
                }
                z = true;
            } else {
                if (z) {
                    break;
                }
                sbBorrowBuilder.append(this.tq.consume());
            }
        }
        return StringUtil.releaseBuilder(sbBorrowBuilder);
    }

    private Evaluator consumeEvaluator() {
        if (this.tq.matchChomp("#")) {
            return byId();
        }
        if (this.tq.matchChomp(".")) {
            return byClass();
        }
        if (this.tq.matchesWord() || this.tq.matches("*|")) {
            return byTag();
        }
        if (this.tq.matches("[")) {
            return byAttribute();
        }
        if (this.tq.matchChomp("*")) {
            return new Evaluator.AllElements();
        }
        if (this.tq.matchChomp(":")) {
            return parsePseudoSelector();
        }
        throw new Selector.SelectorParseException("Could not parse query '%s': unexpected token at '%s'", this.query, this.tq.remainder());
    }

    private Evaluator parsePseudoSelector() {
        String strConsumeCssIdentifier = this.tq.consumeCssIdentifier();
        strConsumeCssIdentifier.hashCode();
        switch (strConsumeCssIdentifier) {
            case "containsData":
                return containsData();
            case "first-child":
                return new Evaluator.IsFirstChild();
            case "matchesWholeText":
                return matchesWholeText(false);
            case "nth-child":
                return cssNthChild(false, false);
            case "nth-last-child":
                return cssNthChild(true, false);
            case "only-child":
                return new Evaluator.IsOnlyChild();
            case "nth-of-type":
                return cssNthChild(false, true);
            case "nth-last-of-type":
                return cssNthChild(true, true);
            case "contains":
                return contains(false);
            case "containsWholeOwnText":
                return containsWholeText(true);
            case "eq":
                return new Evaluator.IndexEquals(consumeIndex());
            case "gt":
                return new Evaluator.IndexGreaterThan(consumeIndex());
            case "is":
                return is();
            case "lt":
                return new Evaluator.IndexLessThan(consumeIndex());
            case "has":
                return has();
            case "not":
                return not();
            case "root":
                return new Evaluator.IsRoot();
            case "empty":
                return new Evaluator.IsEmpty();
            case "containsOwn":
                return contains(true);
            case "matchText":
                return new Evaluator.MatchText();
            case "last-child":
                return new Evaluator.IsLastChild();
            case "matches":
                return matches(false);
            case "matchesWholeOwnText":
                return matchesWholeText(true);
            case "first-of-type":
                return new Evaluator.IsFirstOfType();
            case "only-of-type":
                return new Evaluator.IsOnlyOfType();
            case "matchesOwn":
                return matches(true);
            case "containsWholeText":
                return containsWholeText(false);
            case "last-of-type":
                return new Evaluator.IsLastOfType();
            default:
                throw new Selector.SelectorParseException("Could not parse query '%s': unexpected token at '%s'", this.query, this.tq.remainder());
        }
    }

    private Evaluator byId() {
        String strConsumeCssIdentifier = this.tq.consumeCssIdentifier();
        Validate.notEmpty(strConsumeCssIdentifier);
        return new Evaluator.Id(strConsumeCssIdentifier);
    }

    private Evaluator byClass() {
        String strConsumeCssIdentifier = this.tq.consumeCssIdentifier();
        Validate.notEmpty(strConsumeCssIdentifier);
        return new Evaluator.Class(strConsumeCssIdentifier.trim());
    }

    private Evaluator byTag() {
        String strNormalize = Normalizer.normalize(this.tq.consumeElementSelector());
        Validate.notEmpty(strNormalize);
        if (strNormalize.startsWith("*|")) {
            return new CombiningEvaluator.Or(new Evaluator.Tag(strNormalize.substring(2)), new Evaluator.TagEndsWith(strNormalize.replace("*|", ":")));
        }
        if (strNormalize.contains("|")) {
            strNormalize = strNormalize.replace("|", ":");
        }
        return new Evaluator.Tag(strNormalize);
    }

    private Evaluator byAttribute() {
        Evaluator attributeWithValueMatching;
        TokenQueue tokenQueue = new TokenQueue(this.tq.chompBalanced('[', ']'));
        String strConsumeToAny = tokenQueue.consumeToAny(AttributeEvals);
        Validate.notEmpty(strConsumeToAny);
        tokenQueue.consumeWhitespace();
        if (tokenQueue.isEmpty()) {
            if (strConsumeToAny.startsWith("^")) {
                return new Evaluator.AttributeStarting(strConsumeToAny.substring(1));
            }
            if (strConsumeToAny.equals("*")) {
                return new Evaluator.AttributeStarting("");
            }
            return new Evaluator.Attribute(strConsumeToAny);
        }
        if (tokenQueue.matchChomp("=")) {
            attributeWithValueMatching = new Evaluator.AttributeWithValue(strConsumeToAny, tokenQueue.remainder());
        } else if (tokenQueue.matchChomp("!=")) {
            attributeWithValueMatching = new Evaluator.AttributeWithValueNot(strConsumeToAny, tokenQueue.remainder());
        } else if (tokenQueue.matchChomp("^=")) {
            attributeWithValueMatching = new Evaluator.AttributeWithValueStarting(strConsumeToAny, tokenQueue.remainder());
        } else if (tokenQueue.matchChomp("$=")) {
            attributeWithValueMatching = new Evaluator.AttributeWithValueEnding(strConsumeToAny, tokenQueue.remainder());
        } else if (tokenQueue.matchChomp("*=")) {
            attributeWithValueMatching = new Evaluator.AttributeWithValueContaining(strConsumeToAny, tokenQueue.remainder());
        } else if (tokenQueue.matchChomp("~=")) {
            attributeWithValueMatching = new Evaluator.AttributeWithValueMatching(strConsumeToAny, Pattern.compile(tokenQueue.remainder()));
        } else {
            throw new Selector.SelectorParseException("Could not parse attribute query '%s': unexpected token at '%s'", this.query, tokenQueue.remainder());
        }
        return attributeWithValueMatching;
    }

    private Evaluator cssNthChild(boolean z, boolean z2) {
        String strNormalize = Normalizer.normalize(consumeParens());
        Matcher matcher = NTH_AB.matcher(strNormalize);
        Matcher matcher2 = NTH_B.matcher(strNormalize);
        int i = 2;
        int i2 = 1;
        if (!"odd".equals(strNormalize)) {
            if ("even".equals(strNormalize)) {
                i2 = 0;
            } else if (matcher.matches()) {
                int i3 = matcher.group(3) != null ? Integer.parseInt(matcher.group(1).replaceFirst("^\\+", "")) : 1;
                i2 = matcher.group(4) != null ? Integer.parseInt(matcher.group(4).replaceFirst("^\\+", "")) : 0;
                i = i3;
            } else if (matcher2.matches()) {
                i2 = Integer.parseInt(matcher2.group().replaceFirst("^\\+", ""));
                i = 0;
            } else {
                throw new Selector.SelectorParseException("Could not parse nth-index '%s': unexpected format", strNormalize);
            }
        }
        if (z2) {
            if (z) {
                return new Evaluator.IsNthLastOfType(i, i2);
            }
            return new Evaluator.IsNthOfType(i, i2);
        }
        if (z) {
            return new Evaluator.IsNthLastChild(i, i2);
        }
        return new Evaluator.IsNthChild(i, i2);
    }

    private String consumeParens() {
        return this.tq.chompBalanced('(', ')');
    }

    private int consumeIndex() {
        String strTrim = consumeParens().trim();
        Validate.isTrue(StringUtil.isNumeric(strTrim), "Index must be numeric");
        return Integer.parseInt(strTrim);
    }

    private Evaluator has() {
        String strConsumeParens = consumeParens();
        Validate.notEmpty(strConsumeParens, ":has(selector) sub-select must not be empty");
        return new StructuralEvaluator.Has(parse(strConsumeParens));
    }

    private Evaluator is() {
        String strConsumeParens = consumeParens();
        Validate.notEmpty(strConsumeParens, ":is(selector) sub-select must not be empty");
        return new StructuralEvaluator.Is(parse(strConsumeParens));
    }

    private Evaluator contains(boolean z) {
        String str = z ? ":containsOwn" : ":contains";
        String strUnescape = TokenQueue.unescape(consumeParens());
        Validate.notEmpty(strUnescape, str.concat("(text) query must not be empty"));
        if (z) {
            return new Evaluator.ContainsOwnText(strUnescape);
        }
        return new Evaluator.ContainsText(strUnescape);
    }

    private Evaluator containsWholeText(boolean z) {
        String str = z ? ":containsWholeOwnText" : ":containsWholeText";
        String strUnescape = TokenQueue.unescape(consumeParens());
        Validate.notEmpty(strUnescape, str.concat("(text) query must not be empty"));
        if (z) {
            return new Evaluator.ContainsWholeOwnText(strUnescape);
        }
        return new Evaluator.ContainsWholeText(strUnescape);
    }

    private Evaluator containsData() {
        String strUnescape = TokenQueue.unescape(consumeParens());
        Validate.notEmpty(strUnescape, ":containsData(text) query must not be empty");
        return new Evaluator.ContainsData(strUnescape);
    }

    private Evaluator matches(boolean z) {
        String str = z ? ":matchesOwn" : ":matches";
        String strConsumeParens = consumeParens();
        Validate.notEmpty(strConsumeParens, str.concat("(regex) query must not be empty"));
        if (z) {
            return new Evaluator.MatchesOwn(Pattern.compile(strConsumeParens));
        }
        return new Evaluator.Matches(Pattern.compile(strConsumeParens));
    }

    private Evaluator matchesWholeText(boolean z) {
        String str = z ? ":matchesWholeOwnText" : ":matchesWholeText";
        String strConsumeParens = consumeParens();
        Validate.notEmpty(strConsumeParens, str.concat("(regex) query must not be empty"));
        if (z) {
            return new Evaluator.MatchesWholeOwnText(Pattern.compile(strConsumeParens));
        }
        return new Evaluator.MatchesWholeText(Pattern.compile(strConsumeParens));
    }

    private Evaluator not() {
        String strConsumeParens = consumeParens();
        Validate.notEmpty(strConsumeParens, ":not(selector) subselect must not be empty");
        return new StructuralEvaluator.Not(parse(strConsumeParens));
    }

    public String toString() {
        return this.query;
    }
}
