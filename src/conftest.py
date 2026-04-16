import logging

import pytest


@pytest.fixture
def lgr(request) -> logging.Logger:
    return logging.getLogger(request.node.name)
