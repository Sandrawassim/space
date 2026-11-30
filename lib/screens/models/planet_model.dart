class PlanetModel {
  final String name;
  final String pngImage;
  final String model3D;
  final String title;
  final String about;
  final double distanceFromSunKm;
  final double lengthOfDayHours;
  final double orbitalPeriodEarthYears;
  final double radiusKm;
  final double massKg;
  final double gravityMs2;
  final double surfaceAreaKm2;

  const PlanetModel({
    required this.name,
    required this.pngImage,
    required this.model3D,
    required this.title,
    required this.about,
    required this.distanceFromSunKm,
    required this.lengthOfDayHours,
    required this.orbitalPeriodEarthYears,
    required this.radiusKm,
    required this.massKg,
    required this.gravityMs2,
    required this.surfaceAreaKm2,
  });

  static const List<PlanetModel> planets = [
    PlanetModel(
      name: 'Sun',
      pngImage: 'sun.png',
      model3D: 'sun.glb',
      title: "The Sun: Our Solar System's Star",
      about:
      "The Sun is the heart of our solar system, a massive ball of plasma that provides heat, light, and energy to everything within its gravitational pull. Its immense size and temperature are fueled by nuclear fusion, a process that combines hydrogen atoms into helium, releasing vast amounts of energy. The Sun's magnetic field, which is constantly changing, influences solar activity like sunspots and solar flares, affecting space weather and potentially disrupting Earth-based technologies.",
      distanceFromSunKm: 0.0,
      lengthOfDayHours: 0.0,
      orbitalPeriodEarthYears: 0.0,
      radiusKm: 695700.0,
      massKg: 1.989e30,
      gravityMs2: 274.0,
      surfaceAreaKm2: 6.09e12,
    ),
    PlanetModel(
      name: 'Mercury',
      pngImage: 'mercury.png',
      model3D: 'mercury.glb',
      title: 'Mercury: The Closest Planet',
      about:
      "The Sun is the heart of our solar system, a massive ball of plasma that provides heat, light, and energy to everything within its gravitational pull. Its immense size and temperature are fueled by nuclear fusion, a process that combines hydrogen atoms into helium, releasing vast amounts of energy. The Sun's magnetic field, which is constantly changing, influences solar activity like sunspots and solar flares, affecting space weather and potentially disrupting Earth-based technologies.",
      distanceFromSunKm: 57909227.0,
      lengthOfDayHours: 1407.60,
      orbitalPeriodEarthYears: 0.24,
      radiusKm: 2439.70,
      massKg: 3.301e23,
      gravityMs2: 3.7,
      surfaceAreaKm2: 7.48e7,
    ),
    PlanetModel(
      name: 'Venus',
      pngImage: 'venus.png',
      model3D: 'venus.glb',
      title: "Venus: Earth's Toxic Twin",
      about:
      "Venus is often referred to as Earth's twin due to its similar size and composition. However, its thick atmosphere, composed primarily of carbon dioxide, traps heat, making it the hottest planet in our solar system. This greenhouse effect has created a hostile environment with temperatures hot enough to melt lead. Venus is also shrouded in a thick layer of sulfuric acid clouds, which reflect sunlight and give it a yellowish appearance.",
      distanceFromSunKm: 108209072.0,
      lengthOfDayHours: 5832.20,
      orbitalPeriodEarthYears: 0.62,
      radiusKm: 6051.80,
      massKg: 4.867e24,
      gravityMs2: 8.87,
      surfaceAreaKm2: 4.60e8,
    ),
    PlanetModel(
      name: 'Earth',
      pngImage: 'earth.png',
      model3D: 'earth.glb',
      title: 'Earth: Our Blue Marble',
      about:
      "Earth is the only known planet in the universe that supports life. Its unique combination of factors, including liquid water, a breathable atmosphere, and a suitable distance from the Sun, has created the ideal conditions for the development of complex organisms. Earth's magnetic field protects it from harmful solar radiation, and its atmosphere helps to regulate temperature and weather patterns.",
      distanceFromSunKm: 149598026.0,
      lengthOfDayHours: 23.93,
      orbitalPeriodEarthYears: 1.0,
      radiusKm: 6371.0,
      massKg: 5.972e24,
      gravityMs2: 9.81,
      surfaceAreaKm2: 5.10e8,
    ),
    PlanetModel(
      name: 'Mars',
      pngImage: 'mars.png',
      model3D: 'mars.glb',
      title: 'Mars: The Red Planet',
      about:
      "Mars, often called the Red Planet due to its reddish hue caused by iron oxide, is a cold, rocky world with a thin atmosphere. It has polar ice caps, ancient riverbeds, and evidence of past volcanic activity, suggesting that it once had a warmer, wetter climate. Mars is a prime target for exploration due to its potential for past or present life, and NASA's Perseverance rover is currently searching for signs of ancient microbial life on the planet's surface.",
      distanceFromSunKm: 227943824.0,
      lengthOfDayHours: 24.62,
      orbitalPeriodEarthYears: 1.88,
      radiusKm: 3389.50,
      massKg: 6.39e23,
      gravityMs2: 3.71,
      surfaceAreaKm2: 1.45e8,
    ),
    PlanetModel(
      name: 'Jupiter',
      pngImage: 'jupiter.png',
      model3D: 'jupiter.glb',
      title: 'Jupiter: The Gas Giant',
      about:
      "Jupiter is the largest planet in our solar system, a gas giant composed primarily of hydrogen and helium. Its Great Red Spot, a massive storm that has been raging for centuries, is a testament to its turbulent atmosphere. Jupiter has a strong magnetic field and numerous moons, including Europa, which is believed to have a subsurface ocean that could potentially harbor life.",
      distanceFromSunKm: 778547669.0,
      lengthOfDayHours: 9.92,
      orbitalPeriodEarthYears: 11.86,
      radiusKm: 69911.0,
      massKg: 1.898e27,
      gravityMs2: 24.79,
      surfaceAreaKm2: 6.21e15,
    ),
    PlanetModel(
      name: 'Saturn',
      pngImage: 'saturn.png',
      model3D: 'saturn.glb',
      title: 'Saturn: The Ringed Planet',
      about:
      "Saturn is best known for its spectacular rings, which are composed of countless ice particles and rocks. It is a gas giant with a composition similar to Jupiter, but its rings and moons give it a distinct appearance. Saturn's largest moon, Titan, has a thick atmosphere and is the only known celestial body outside of Earth with liquid lakes and rivers.",
      distanceFromSunKm: 1426666422.0,
      lengthOfDayHours: 10.66,
      orbitalPeriodEarthYears: 29.46,
      radiusKm: 58232.0,
      massKg: 5.683e26,
      gravityMs2: 10.44,
      surfaceAreaKm2: 4.27e15,
    ),
    PlanetModel(
      name: 'Uranus',
      pngImage: 'uranus.png',
      model3D: 'uranus.glb',
      title: 'Uranus: The Tilted Planet',
      about:
      "Uranus is an ice giant with a unique axial tilt, causing its seasons to be extreme. It is surrounded by faint rings and has numerous moons, including Miranda, known for its chaotic terrain. Uranus's atmosphere is composed primarily of hydrogen, helium, and methane, giving it a pale blue color.",
      distanceFromSunKm: 2870990000.0,
      lengthOfDayHours: 17.24,
      orbitalPeriodEarthYears: 84.01,
      radiusKm: 25362.0,
      massKg: 8.681e25,
      gravityMs2: 8.69,
      surfaceAreaKm2: 8.1e15,
    ),
    PlanetModel(
      name: 'Neptune',
      pngImage: 'neptune.png',
      model3D: 'neptune.glb',
      title: 'Neptune: The Distant World',
      about:
      "Neptune is the farthest planet from the Sun and is another ice giant. Its atmosphere is similar to Uranus, but it is a deeper blue color due to the presence of methane. Neptune has several moons, including Triton, which orbits the planet in a retrograde direction and is believed to be a captured Kuiper Belt object.",
      distanceFromSunKm: 4498252900.0,
      lengthOfDayHours: 16.11,
      orbitalPeriodEarthYears: 164.8,
      radiusKm: 24622.0,
      massKg: 1.024e26,
      gravityMs2: 11.15,
      surfaceAreaKm2: 7.65e15,
    ),
  ];
}