cmake_minimum_required(VERSION 3.20)

if(DEFINED MACRODUCK_SOURCE_DIR AND EXISTS "${MACRODUCK_SOURCE_DIR}/cmake/macroduck.cmake")
    include("${MACRODUCK_SOURCE_DIR}/cmake/macroduck.cmake")
else()
	include("${CMAKE_CURRENT_LIST_DIR}/vendor/macroduck/cmake/macroduck.cmake")
endif()

macroduck_sql_extension(
    NAME macroduck_demo
    VERSION "0.4.0"
    DESCRIPTION "Demo of macroduck end to end"
    SQL_FILES
        sql/macros.sql
        sql/scalar_macros.sql
        sql/table_macros.sql
)
