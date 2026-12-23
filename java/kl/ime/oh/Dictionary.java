package kl.ime.oh;

/* JADX INFO: loaded from: classes.dex */
public abstract class Dictionary {
    protected static final int FULL_WORD_FREQ_MULTIPLIER = 2;
    protected static final boolean INCLUDE_TYPED_WORD_IF_VALID = true;

    public enum DataType {
        UNIGRAM,
        BIGRAM
    }

    public interface WordCallback {
        boolean addWord(String str, int i);

        boolean addWord(char[] cArr, int i, int i2, int i3, int i4, DataType dataType);
    }

    public void close() {
    }

    public void getBigrams(W w, CharSequence charSequence, WordCallback wordCallback, int[] iArr) {
    }

    public abstract boolean isValidWord(CharSequence charSequence);

    protected boolean same(char[] cArr, int i, CharSequence charSequence) {
        if (charSequence == null || charSequence.length() != i) {
            return false;
        }
        for (int i2 = 0; i2 < i; i2++) {
            if (cArr[i2] != charSequence.charAt(i2)) {
                return false;
            }
        }
        return true;
    }
}
