import { BrowserRouter, Routes, Route } from "react-router-dom";
import { ProductsListPage } from "./pages/ProductsListPage";
import { ProductDetailPage } from "./pages/ProductDetailPage";
import { CreateProductPage } from "./pages/CreateProductPage";
import { CustomToaster } from "./components/UI/CustomToaster";

function App() {
  return (
    <BrowserRouter>
      <CustomToaster />
      <Routes>
        <Route path="/" element={<ProductsListPage />} />
        <Route path="/products/:id" element={<ProductDetailPage />} />
        <Route path="/products/create" element={<CreateProductPage />} />
      </Routes>
    </BrowserRouter>
  );
}

export default App;
