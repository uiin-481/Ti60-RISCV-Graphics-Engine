#pragma once
#include <cstring>

namespace ti60 {
// If-None-Match uses weak comparison for GET, including lists and '*'.
inline bool etagMatches(const char *header, const char *etag) {
    const size_t size = std::strlen(etag);
    while (*header) {
        while (*header == ' ' || *header == '\t' || *header == ',') ++header;
        if (*header == '*') {
            const char *end = header + 1;
            while (*end == ' ' || *end == '\t') ++end;
            if (!*end || *end == ',') return true;
        }
        if (header[0] == 'W' && header[1] == '/') header += 2;
        if (*header == '"') {
            const char *end = std::strchr(header + 1, '"');
            if (!end) return false;
            const char *next = end + 1;
            while (*next == ' ' || *next == '\t') ++next;
            if ((!*next || *next == ',') && size_t(end + 1 - header) == size &&
                    !std::strncmp(header, etag, size)) return true;
            header = next;
        }
        while (*header && *header != ',') ++header;
    }
    return false;
}
} // namespace ti60
