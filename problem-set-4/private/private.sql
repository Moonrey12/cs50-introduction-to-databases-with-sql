-- Create message view
CREATE VIEW message AS
SELECT phrase
FROM (
    SELECT 1 AS sequence,
           SUBSTR(sentence, 98, 4) AS phrase
    FROM sentences
    WHERE id = 14

    UNION ALL

    SELECT 2,
           SUBSTR(sentence, 3, 5)
    FROM sentences
    WHERE id = 114

    UNION ALL

    SELECT 3,
           SUBSTR(sentence, 72, 9)
    FROM sentences
    WHERE id = 618

    UNION ALL

    SELECT 4,
           SUBSTR(sentence, 7, 3)
    FROM sentences
    WHERE id = 630

    UNION ALL

    SELECT 5,
           SUBSTR(sentence, 12, 5)
    FROM sentences
    WHERE id = 932

    UNION ALL

    SELECT 6,
           SUBSTR(sentence, 50, 7)
    FROM sentences
    WHERE id = 2230

    UNION ALL

    SELECT 7,
           SUBSTR(sentence, 44, 10)
    FROM sentences
    WHERE id = 2346

    UNION ALL

    SELECT 8,
           SUBSTR(sentence, 14, 5)
    FROM sentences
    WHERE id = 3041
)
ORDER BY sequence;