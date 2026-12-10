func on_planet(planet, seconds):
    const DAY_LENGTHS = {
        "Mercury": 0.2408467,
        "Venus": 0.61519726,
        "Earth": 1.0,
        "Mars": 1.8808158,
        "Jupiter": 11.862615,
        "Saturn": 29.447498,
        "Uranus": 84.016846,
        "Neptune": 164.79132,
    }
	if planet not in DAY_LENGTHS: return null
    const EARTH_DAY_IN_SECONDS = 31557600
    return seconds / (EARTH_DAY_IN_SECONDS * DAY_LENGTHS[planet])