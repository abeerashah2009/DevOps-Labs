"""Central logging configuration for every opskit module."""
import logging
import os
import sys

FORMAT = "%(asctime)s %(levelname)-8s %(name)s: %(message)s"


def setup_logging(level=None):
    """Configure logging from argument, environment, or INFO."""
    level = (level or os.environ.get("OPSKIT_LOG_LEVEL", "INFO")).upper()
    logging.basicConfig(
        level=level,
        format=FORMAT,
        stream=sys.stderr,
        force=True,
    )
