export default function Footer() {
  return (
    <footer className="bg-gray-800  text-white py-8 mt-16">
      <div className="container mx-auto px-4 text-center">
        <div className="flex justify-center space-x-6 mb-4">
          <a
            href="https://github.com/ChandraSaiBadam"
            target="_blank"
            rel="noopener noreferrer"
            className="text-white hover:text-gray-300"
          >
            GitHub
          </a>
          <a
            href="https://www.linkedin.com/in/chandra-sai-badam-883176240/"
            target="_blank"
            rel="noopener noreferrer"
            className="text-white text-white hover:text-gray-300"
          >
            LinkedIn
          </a>
          <a href="tel:7780673633" className="text-white hover:text-gray-300">
            Phone: 7780673633
          </a>
        </div>
        <p className="text-white">
          &copy; 2024 Blogging Platform. All rights reserved.
        </p>
      </div>
    </footer>
  );
}
