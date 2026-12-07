if [[ -z "${CKAN_SRC}" ]]; then
  echo "CKAN_SRC environment variable not found"
  echo "  Setting TWDH_SRC to /usr/lib/ckan/default/src/"
  TWDH_SRC="/usr/lib/ckan/default/src/"
else
  echo "CKAN_SRC environment variable not found"
  TWDH_SRC="${CKAN_SRC}"
  echo "  Setting TWDH_SRC to ${CKAN_SRC}"
fi

if [ -d $TWDH_SRC ]; then
  echo 'Found TWDH source directory'
else
  echo 'TWDH_SRC directory does not exist'
  echo ${TWDH_SRC}
  echo 'Please set your CKAN_SRC environment variable'
  echo 'to point to the location of your CKAN source tree'
  exit
fi


