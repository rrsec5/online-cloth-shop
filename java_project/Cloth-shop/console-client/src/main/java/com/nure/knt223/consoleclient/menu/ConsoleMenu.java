package com.nure.knt223.consoleclient.menu;

import com.nure.knt223.consoleclient.client.ProductApiClient;
import com.nure.knt223.consoleclient.dto.CreateProductRequest;
import com.nure.knt223.consoleclient.dto.ProductDTO;
import com.nure.knt223.consoleclient.dto.UpdateProductRequest;
import org.springframework.boot.CommandLineRunner;
import org.springframework.stereotype.Component;

import java.math.BigDecimal;
import java.util.List;
import java.util.Scanner;

@Component
public class ConsoleMenu implements CommandLineRunner {

    private final ProductApiClient client;
    private final Scanner scanner = new Scanner(System.in);

    public ConsoleMenu(ProductApiClient client) {
        this.client = client;
    }

    @Override
    public void run(String... args) {
        while (true) {
            printMenu();
            int choice = readInt("Choose option: ");

            try {
                switch (choice) {
                    case 1 -> createProduct();
                    case 2 -> getAllProducts();
                    case 3 -> getProductById();
                    case 4 -> patchProduct();
                    case 5 -> deleteProduct();
                    case 6 -> searchProducts();
                    case 0 -> {
                        System.out.println("Exit...");
                        return;
                    }
                    default -> System.out.println("Wrong menu option");
                }
            } catch (Exception e) {
                System.out.println("Error: " + e.getMessage());
            }
        }
    }

    private void printMenu() {
        System.out.println("""
                \n=== CATALOG CONSOLE CLIENT ===
                1. Create product
                2. Get all products
                3. Get product by ID
                4. Update product
                5. Delete product
                6. Search products
                0. Exit
                """);
    }

    private void createProduct() {
        CreateProductRequest r = new CreateProductRequest();
        r.setPrice(new BigDecimal(read("Price: ")));
        r.setCategoryId(readInt("Category ID: "));
        r.setBrandId(readInt("Brand ID: "));
        r.setColorId(readInt("Color ID: "));
        r.setSizeId(readInt("Size ID: "));
        r.setAmount(readInt("Amount: "));

        System.out.println(client.create(r));
    }

    private void getAllProducts() {
        client.getAll().forEach(System.out::println);
    }

    private void getProductById() {
        System.out.println(client.getById(readInt("Product ID: ")));
    }

    private void patchProduct() {
        Integer id = readInt("Product ID: ");
        UpdateProductRequest r = new UpdateProductRequest();
        r.setAmount(readInt("New Amount: "));
        r.setPrice(new BigDecimal(read("New price: ")));

        System.out.println(client.patch(id, r));
    }

    private void deleteProduct() {
        client.delete(readInt("Product ID: "));
        System.out.println("Deleted");
    }

    private void searchProducts() {
        System.out.println("""
            Search by:
            1. Name
            2. Category ID
            3. Brand ID
            4. Color ID
            5. Size ID
            6. Price range
            """);

        int option = readInt("Choose search option: ");

        List<ProductDTO> result = switch (option) {
            case 1 -> client.search(read("Name: "),
                    null, null, null, null, null, null);

            case 2 -> client.search(null,
                    readInt("Category ID: "), null, null, null, null, null);

            case 3 -> client.search(null,
                    null, readInt("Brand ID: "), null, null, null, null);

            case 4 -> client.search(null,
                    null, null, readInt("Color ID: "), null, null, null);

            case 5 -> client.search(null,
                    null, null, null, readInt("Size ID: "), null, null);

            case 6 -> client.search(null,
                    null, null, null, null,
                    new BigDecimal(read("Min price: ")),
                    new BigDecimal(read("Max price: ")));

            default -> {
                System.out.println("Wrong option");
                yield List.of();
            }
        };

        if (result.isEmpty()) {
            System.out.println("No products found");
        } else {
            result.forEach(System.out::println);
        }
    }


    /* ===== Helpers ===== */

    private String read(String msg) {
        System.out.print(msg);
        return scanner.nextLine();
    }

    private int readInt(String msg) {
        return Integer.parseInt(read(msg));
    }

}

