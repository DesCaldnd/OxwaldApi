package pulse

import (
	"crypto/rand"
	"encoding/binary"
	"encoding/hex"
	"time"
)

// NewUUIDv7 generates a time-ordered RFC 9562 UUIDv7 string using the current UTC timestamp
// and cryptographically secure random bits.
func NewUUIDv7() string {
	return newUUIDv7At(time.Now().UTC())
}

func newUUIDv7At(t time.Time) string {
	var u [16]byte

	ms := uint64(t.UnixMilli())
	// 48-bit big-endian Unix timestamp in milliseconds.
	u[0] = byte(ms >> 40)
	u[1] = byte(ms >> 32)
	u[2] = byte(ms >> 24)
	u[3] = byte(ms >> 16)
	u[4] = byte(ms >> 8)
	u[5] = byte(ms)

	// Fill remaining 10 bytes with crypto/rand; fall back to timestamp-derived bits if unavailable.
	if _, err := rand.Read(u[6:]); err != nil {
		binary.BigEndian.PutUint64(u[6:14], uint64(t.UnixNano()))
	}

	// Set version 7 (0111) in the high nibble of byte 6.
	u[6] = (u[6] & 0x0f) | 0x70
	// Set RFC 4122 / 9562 variant (10xx) in the top two bits of byte 8.
	u[8] = (u[8] & 0x3f) | 0x80

	var dst [36]byte
	hex.Encode(dst[0:8], u[0:4])
	dst[8] = '-'
	hex.Encode(dst[9:13], u[4:6])
	dst[13] = '-'
	hex.Encode(dst[14:18], u[6:8])
	dst[18] = '-'
	hex.Encode(dst[19:23], u[8:10])
	dst[23] = '-'
	hex.Encode(dst[24:36], u[10:16])
	return string(dst[:])
}
