package org.jsoup.select;

import androidx.emoji2.text.flatbuffer.Utf8Old$$ExternalSyntheticThreadLocal1;
import java.util.ArrayList;
import java.util.IdentityHashMap;
import java.util.function.Supplier;
import org.jsoup.internal.StringUtil;
import org.jsoup.nodes.Element;
import org.jsoup.nodes.NodeIterator;

/* JADX INFO: loaded from: classes2.dex */
abstract class StructuralEvaluator extends Evaluator {
    final Evaluator evaluator;
    final ThreadLocal<IdentityHashMap<Element, IdentityHashMap<Element, Boolean>>> threadMemo = new Utf8Old$$ExternalSyntheticThreadLocal1(new Supplier() { // from class: org.jsoup.select.StructuralEvaluator$$ExternalSyntheticLambda0
        @Override // java.util.function.Supplier
        public final Object get() {
            return StructuralEvaluator.$r8$lambda$g1bKX7VgjnMTK9HK56GvBI6Fqxo();
        }
    });

    public static /* synthetic */ IdentityHashMap $r8$lambda$g1bKX7VgjnMTK9HK56GvBI6Fqxo() {
        return new IdentityHashMap();
    }

    public StructuralEvaluator(Evaluator evaluator) {
        this.evaluator = evaluator;
    }

    boolean memoMatches(Element element, Element element2) {
        IdentityHashMap<Element, IdentityHashMap<Element, Boolean>> identityHashMap = this.threadMemo.get();
        IdentityHashMap<Element, Boolean> identityHashMap2 = identityHashMap.get(element);
        if (identityHashMap2 == null) {
            identityHashMap2 = new IdentityHashMap<>();
            identityHashMap.put(element, identityHashMap2);
        }
        Boolean boolValueOf = identityHashMap2.get(element2);
        if (boolValueOf == null) {
            boolValueOf = Boolean.valueOf(this.evaluator.m1925lambda$asPredicate$0$orgjsoupselectEvaluator(element, element2));
            identityHashMap2.put(element2, boolValueOf);
        }
        return boolValueOf.booleanValue();
    }

    @Override // org.jsoup.select.Evaluator
    protected void reset() {
        this.threadMemo.get().clear();
        super.reset();
    }

    static class Root extends Evaluator {
        @Override // org.jsoup.select.Evaluator
        protected int cost() {
            return 1;
        }

        @Override // org.jsoup.select.Evaluator
        /* JADX INFO: renamed from: matches */
        public boolean m1925lambda$asPredicate$0$orgjsoupselectEvaluator(Element element, Element element2) {
            return element == element2;
        }

        Root() {
        }

        public String toString() {
            return "";
        }
    }

    static class Has extends StructuralEvaluator {
        static final ThreadLocal<NodeIterator<Element>> ThreadElementIter = new Utf8Old$$ExternalSyntheticThreadLocal1(new Supplier() { // from class: org.jsoup.select.StructuralEvaluator$Has$$ExternalSyntheticLambda0
            @Override // java.util.function.Supplier
            public final Object get() {
                return StructuralEvaluator.Has.lambda$static$0();
            }
        });

        static /* synthetic */ NodeIterator lambda$static$0() {
            return new NodeIterator(new Element("html"), Element.class);
        }

        public Has(Evaluator evaluator) {
            super(evaluator);
        }

        @Override // org.jsoup.select.Evaluator
        /* JADX INFO: renamed from: matches */
        public boolean m1925lambda$asPredicate$0$orgjsoupselectEvaluator(Element element, Element element2) {
            NodeIterator<Element> nodeIterator = ThreadElementIter.get();
            nodeIterator.restart(element2);
            while (nodeIterator.hasNext()) {
                Element element3 = (Element) nodeIterator.next();
                if (element3 != element2 && this.evaluator.m1925lambda$asPredicate$0$orgjsoupselectEvaluator(element2, element3)) {
                    return true;
                }
            }
            return false;
        }

        @Override // org.jsoup.select.Evaluator
        protected int cost() {
            return this.evaluator.cost() * 10;
        }

        public String toString() {
            return String.format(":has(%s)", this.evaluator);
        }
    }

    static class Is extends StructuralEvaluator {
        public Is(Evaluator evaluator) {
            super(evaluator);
        }

        @Override // org.jsoup.select.Evaluator
        /* JADX INFO: renamed from: matches */
        public boolean m1925lambda$asPredicate$0$orgjsoupselectEvaluator(Element element, Element element2) {
            return this.evaluator.m1925lambda$asPredicate$0$orgjsoupselectEvaluator(element, element2);
        }

        @Override // org.jsoup.select.Evaluator
        protected int cost() {
            return this.evaluator.cost() + 2;
        }

        public String toString() {
            return String.format(":is(%s)", this.evaluator);
        }
    }

    static class Not extends StructuralEvaluator {
        public Not(Evaluator evaluator) {
            super(evaluator);
        }

        @Override // org.jsoup.select.Evaluator
        /* JADX INFO: renamed from: matches */
        public boolean m1925lambda$asPredicate$0$orgjsoupselectEvaluator(Element element, Element element2) {
            return !memoMatches(element, element2);
        }

        @Override // org.jsoup.select.Evaluator
        protected int cost() {
            return this.evaluator.cost() + 2;
        }

        public String toString() {
            return String.format(":not(%s)", this.evaluator);
        }
    }

    static class Parent extends StructuralEvaluator {
        public Parent(Evaluator evaluator) {
            super(evaluator);
        }

        @Override // org.jsoup.select.Evaluator
        /* JADX INFO: renamed from: matches */
        public boolean m1925lambda$asPredicate$0$orgjsoupselectEvaluator(Element element, Element element2) {
            if (element == element2) {
                return false;
            }
            for (Element elementParent = element2.parent(); elementParent != null; elementParent = elementParent.parent()) {
                if (memoMatches(element, elementParent)) {
                    return true;
                }
                if (elementParent == element) {
                    break;
                }
            }
            return false;
        }

        @Override // org.jsoup.select.Evaluator
        protected int cost() {
            return this.evaluator.cost() * 2;
        }

        public String toString() {
            return String.format("%s ", this.evaluator);
        }
    }

    @Deprecated
    static class ImmediateParent extends StructuralEvaluator {
        public ImmediateParent(Evaluator evaluator) {
            super(evaluator);
        }

        @Override // org.jsoup.select.Evaluator
        /* JADX INFO: renamed from: matches */
        public boolean m1925lambda$asPredicate$0$orgjsoupselectEvaluator(Element element, Element element2) {
            Element elementParent;
            return (element == element2 || (elementParent = element2.parent()) == null || !memoMatches(element, elementParent)) ? false : true;
        }

        @Override // org.jsoup.select.Evaluator
        protected int cost() {
            return this.evaluator.cost() + 1;
        }

        public String toString() {
            return String.format("%s > ", this.evaluator);
        }
    }

    static class ImmediateParentRun extends Evaluator {
        int cost;
        final ArrayList<Evaluator> evaluators;

        public ImmediateParentRun(Evaluator evaluator) {
            ArrayList<Evaluator> arrayList = new ArrayList<>();
            this.evaluators = arrayList;
            this.cost = 2;
            arrayList.add(evaluator);
            this.cost += evaluator.cost();
        }

        void add(Evaluator evaluator) {
            this.evaluators.add(evaluator);
            this.cost += evaluator.cost();
        }

        @Override // org.jsoup.select.Evaluator
        /* JADX INFO: renamed from: matches */
        public boolean m1925lambda$asPredicate$0$orgjsoupselectEvaluator(Element element, Element element2) {
            if (element2 == element) {
                return false;
            }
            for (int size = this.evaluators.size() - 1; size >= 0; size--) {
                if (element2 == null || !this.evaluators.get(size).m1925lambda$asPredicate$0$orgjsoupselectEvaluator(element, element2)) {
                    return false;
                }
                element2 = element2.parent();
            }
            return true;
        }

        @Override // org.jsoup.select.Evaluator
        protected int cost() {
            return this.cost;
        }

        public String toString() {
            return StringUtil.join(this.evaluators, " > ");
        }
    }

    static class PreviousSibling extends StructuralEvaluator {
        public PreviousSibling(Evaluator evaluator) {
            super(evaluator);
        }

        @Override // org.jsoup.select.Evaluator
        /* JADX INFO: renamed from: matches */
        public boolean m1925lambda$asPredicate$0$orgjsoupselectEvaluator(Element element, Element element2) {
            if (element == element2) {
                return false;
            }
            for (Element elementFirstElementSibling = element2.firstElementSibling(); elementFirstElementSibling != null && elementFirstElementSibling != element2; elementFirstElementSibling = elementFirstElementSibling.nextElementSibling()) {
                if (memoMatches(element, elementFirstElementSibling)) {
                    return true;
                }
            }
            return false;
        }

        @Override // org.jsoup.select.Evaluator
        protected int cost() {
            return this.evaluator.cost() * 3;
        }

        public String toString() {
            return String.format("%s ~ ", this.evaluator);
        }
    }

    static class ImmediatePreviousSibling extends StructuralEvaluator {
        public ImmediatePreviousSibling(Evaluator evaluator) {
            super(evaluator);
        }

        @Override // org.jsoup.select.Evaluator
        /* JADX INFO: renamed from: matches */
        public boolean m1925lambda$asPredicate$0$orgjsoupselectEvaluator(Element element, Element element2) {
            Element elementPreviousElementSibling;
            return (element == element2 || (elementPreviousElementSibling = element2.previousElementSibling()) == null || !memoMatches(element, elementPreviousElementSibling)) ? false : true;
        }

        @Override // org.jsoup.select.Evaluator
        protected int cost() {
            return this.evaluator.cost() + 2;
        }

        public String toString() {
            return String.format("%s + ", this.evaluator);
        }
    }
}
