import pandas as pd
from source.data_ingestion import transform

def test_transform():
    raw = pd.DataFrame({
        "imdb_id": ["tt1375666", "tt1375666", "tt0068646"],
        "title": ["Inception", "Inception","The GodFather"],
        "year": [2010, 2010, 1998]
    })

    # Act
    result = transform(raw)

    # Assert
    assert isinstance(result, pd.DataFrame)
    assert not result.empty
    assert result.duplicated().sum() == 0 