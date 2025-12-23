// ============ Loading Spinner ============
export const LoadingSpinner = () => (
  // <div className="flex justify-center items-center py-12">
  //   <div className="animate-spin rounded-full h-12 w-12 border-b-2 border-blue-600"></div>
  // </div>
  <div className="min-h-screen bg-linear-to-br from-gray-50 to-blue-50 flex items-center justify-center">
    <div className="animate-spin rounded-full h-12 w-12 border-4 border-blue-600 border-t-transparent" />
  </div>
);
