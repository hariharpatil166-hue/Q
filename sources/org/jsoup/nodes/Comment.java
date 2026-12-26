package org.jsoup.nodes;

import java.io.IOException;
import org.jsoup.parser.ParseSettings;
import org.jsoup.parser.Parser;

/* JADX INFO: loaded from: classes2.dex */
public class Comment extends LeafNode {
    @Override // org.jsoup.nodes.Node
    void outerHtmlTail(Appendable appendable, int i, Document.OutputSettings outputSettings) {
    }

    public Comment(String str) {
        this.value = str;
    }

    @Override // org.jsoup.nodes.Node
    public String nodeName() {
        return "#comment";
    }

    public String getData() {
        return coreValue();
    }

    public Comment setData(String str) {
        coreValue(str);
        return this;
    }

    @Override // org.jsoup.nodes.Node
    void outerHtmlHead(Appendable appendable, int i, Document.OutputSettings outputSettings) throws IOException {
        if (outputSettings.prettyPrint() && ((isEffectivelyFirst() && (this.parentNode instanceof Element) && ((Element) this.parentNode).tag().formatAsBlock()) || outputSettings.outline())) {
            indent(appendable, i, outputSettings);
        }
        appendable.append("<!--").append(getData()).append("-->");
    }

    @Override // org.jsoup.nodes.Node
    public String toString() {
        return outerHtml();
    }

    @Override // org.jsoup.nodes.Node
    /* JADX INFO: renamed from: clone, reason: merged with bridge method [inline-methods] */
    public Comment mo1921clone() {
        return (Comment) super.mo1921clone();
    }

    public boolean isXmlDeclaration() {
        return isXmlDeclarationData(getData());
    }

    private static boolean isXmlDeclarationData(String str) {
        return str.length() > 1 && (str.startsWith("!") || str.startsWith("?"));
    }

    public XmlDeclaration asXmlDeclaration() {
        String data = getData();
        String strSubstring = data.substring(1, data.length() - 1);
        if (isXmlDeclarationData(strSubstring)) {
            return null;
        }
        Document input = Parser.htmlParser().settings(ParseSettings.preserveCase).parseInput("<" + strSubstring + ">", baseUri());
        if (input.body().childrenSize() <= 0) {
            return null;
        }
        Element elementChild = input.body().child(0);
        XmlDeclaration xmlDeclaration = new XmlDeclaration(NodeUtils.parser(input).settings().normalizeTag(elementChild.tagName()), data.startsWith("!"));
        xmlDeclaration.attributes().addAll(elementChild.attributes());
        return xmlDeclaration;
    }
}
