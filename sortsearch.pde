//jsob object og array variabler
JSONObject json;
JSONArray jsonArray;

// Tomme arrays til at gemme data fra JSON filen i sketchbook
String[] names = new String[0];
String[] genders = new String[0];
int[] ages = new int[0];
int[] heights = new int[0];
int[] weights = new int[0];
int[] benches = new int[0];

// De værdier som bliver søgt efter med søgnings algortimerne
String xNames = "Matei";
String xGender = "male";
int xAges = 18;
int xHeights = 180;
int xWeights = 60;
int xBenches = 40;

void setup() {
  //funktion der udtrækker data fra JSON kaldes
  extractJSON();

  // Arrays sorteres ved generaliseret sorterings funktion for int og string
  bubbleSortIntArray(ages);
  bubbleSortIntArray(heights);
  bubbleSortIntArray(weights);
  bubbleSortIntArray(benches);
  bubbleSortStringArray(names);
  bubbleSortStringArray(genders);

  // Alle de forskellige sorterede arrays printes, samt det søgte element og ved hvilken indeks det blev fundet
  println("Sorted Names:");
  printArray(names);

  ArrayList<Integer> resultName = binarySearch(names, xNames);
  if (resultName.isEmpty()) {
    println("Name " + xNames + " not found.");
  } else {
    println("Name " + xNames + " found at indices: " + resultName);
  }

  println("Sorted genders:");
  printArray(genders);

  ArrayList<Integer> resultGender = binarySearch(genders, xGender);
  if (resultGender.isEmpty()) {
    println("Name " + xGender + " not found.");
  } else {
    println("Gender " + xGender + " found at indices: " + resultGender);
  }

  println("Sorted ages:");
  printArray(ages);

  ArrayList<Integer> resultAge = binarySearch(ages, xAges);
  if (resultAge.isEmpty()) {
    println("Age " + xAges + " not found.");
  } else {
    println("Age " + xAges + " found at indices: " + resultAge);
  }

  println("Sorted heights:");
  printArray(heights);

  ArrayList<Integer> resultHeight = binarySearch(heights, xHeights);
  if (resultHeight.isEmpty()) {
    println("Height " + xHeights + " not found.");
  } else {
    println("Height " + xHeights + " found at indices: " + resultHeight);
  }

  println("Sorted weights:");
  printArray(weights);

  ArrayList<Integer> resultWeight = binarySearch(weights, xWeights);
  if (resultWeight.isEmpty()) {
    println("Weight " + xWeights + " not found.");
  } else {
    println("Weight " + xWeights + " found at indices: " + resultWeight);
  }

  println("Sorted benches:");
  printArray(benches);

  ArrayList<Integer> resultBench = binarySearch(benches, xBenches);
  if (resultBench.isEmpty()) {
    println("Bench press amount not found.");
  } else {
    println("Bench press amount " + xBenches + " found at indices: " + resultBench);
  }
  // no loop fordi det ikke skal ske flere gange
  noLoop();
}

// Generaliseret bubble sorterings funktion for integers
void bubbleSortIntArray(int[] arr) {
  boolean swapped;
  int n = arr.length;
  for (int i = 0; i < n; i++) {
    swapped = false;
    for (int j = 0; j < n - 1; j++) {
      if (arr[j] > arr[j + 1]) {
        int temp = arr[j];
        arr[j] = arr[j + 1];
        arr[j + 1] = temp;
        swapped = true;
      }
    }
    if (!swapped) break;
  }
}

// Generaliseret bubble sorterings funktion for strings
void bubbleSortStringArray(String[] arr) {
  boolean swapped;
  int n = arr.length;
  for (int i = 0; i < n; i++) {
    swapped = false;
    for (int j = 0; j < n - 1; j++) {
      if (arr[j].compareTo(arr[j + 1]) > 0) {
        String temp = arr[j];
        arr[j] = arr[j + 1];
        arr[j + 1] = temp;
        swapped = true;
      }
    }
    if (!swapped) break;
  }
}

// Generaliseret binary søgning funktion for integers
ArrayList<Integer> binarySearch(int[] arr, int target) {
  int left = 0, right = arr.length - 1;
  ArrayList<Integer> result = new ArrayList<Integer>();

  while (left <= right) {
    int mid = (left + right) / 2;

    if (arr[mid] == target) {
      result.add(mid);
      int l = mid - 1;
      while (l >= left && arr[l] == target) result.add(l--);
      int r = mid + 1;
      while (r <= right && arr[r] == target) result.add(r++);
      break;
    } else if (arr[mid] < target) {
      left = mid + 1;
    } else {
      right = mid - 1;
    }
  }
  return result;
}

// Generaliseret binary søgning funktion for strings
ArrayList<Integer> binarySearch(String[] arr, String target) {
  int left = 0, right = arr.length - 1;
  ArrayList<Integer> result = new ArrayList<Integer>();

  while (left <= right) {
    int mid = (left + right) / 2;
    int comparison = arr[mid].compareTo(target);

    if (comparison == 0) {
      result.add(mid);
      int l = mid - 1;
      while (l >= left && arr[l].equals(target)) result.add(l--);
      int r = mid + 1;
      while (r <= right && arr[r].equals(target)) result.add(r++);
      break;
    } else if (comparison < 0) {
      left = mid + 1;
    } else {
      right = mid - 1;
    }
  }
  return result;
}

// Generaliserede funktioner til at printe arrays i kontrollen for forholdsvist integers og strings
void printArray(String[] arr) {
  for (String s : arr) print(s + " ");
  println();
}

void printArray(int[] arr) {
  for (int n : arr) print(n + " ");
  println();
}

void extractJSON(){
// JSON fil indlæses, der gemmes JSONArray variabel ved navn values
  json = loadJSONObject("sample1.json");
  JSONArray values = json.getJSONArray("People");

  // Trækker data ud fra JSON filen, og gemmer dem i variabel JSONObject item
  for (int i = 0; i < values.size(); i++) {
    JSONObject item = values.getJSONObject(i);

    // Tilføjer forskellige variabler fra JSON filen til deres tilhørende array
    names = append(names, item.getString("name"));
    genders = append(genders, item.getString("gender"));
    ages = append(ages, item.getInt("age"));
    heights = append(heights, item.getInt("height"));
    weights = append(weights, item.getInt("weight"));
    benches = append(benches, item.getInt("bench"));
  }
}
