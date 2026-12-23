cmake_minimum_required(VERSION 3.20)

if(DEFINED MACRODUCK_SOURCE_DIR AND EXISTS "${MACRODUCK_SOURCE_DIR}/cmake/macroduck.cmake")
    include("${MACRODUCK_SOURCE_DIR}/cmake/macroduck.cmake")
else()
    include(FetchContent)
    FetchContent_Declare(
        macroduck
        URL https://github.com/lexvicacom/macroduck/archive/main.tar.gz
        DOWNLOAD_EXTRACT_TIMESTAMP TRUE
    )
    FetchContent_MakeAvailable(macroduck)
endif()

macroduck_sql_extension(
    NAME macroduck_demo
    VERSION "0.1.0"
    DESCRIPTION "Demo of macroduck end to end"
    SQL_FILES
    sql/macros.sql
)
