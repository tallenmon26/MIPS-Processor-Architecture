import java.io.BufferedReader;
import java.io.BufferedWriter;
import java.io.FileReader;
import java.io.FileWriter;
import java.io.IOException;

class InstructionReader {
    public static void main(String[] args) {
        String inputFileName = "instruction.txt";
        String outputFileName = "output_hex.txt";

        try (
            BufferedReader reader = new BufferedReader(new FileReader(inputFileName));
            BufferedWriter writer = new BufferedWriter(new FileWriter(outputFileName));
        ) {
            String line;
            while ((line = reader.readLine()) != null) {
                // Use a regular expression to extract the hex value
                String hexValue = extractHexValue(line);
                if (hexValue != null) {
                    writer.write(hexValue);
                    writer.newLine(); // Write a newline after each hex value
                }
            }
            System.out.println("Processing complete. Check the output file: " + outputFileName);
        } catch (IOException e) {
            System.err.println("An error occurred: " + e.getMessage());
        }
    }

    private static String extractHexValue(String line) {
        // Check if the line matches the pattern "32'h<hex_value>"
        int index = line.indexOf("32'h");
        if (index != -1) {
            return line.substring(index + 4, line.indexOf(';', index)).trim();
        }
        return null; // Return null if no hex value is found
    }
}
