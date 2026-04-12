SemanticDB

## Live Demo

[Try SemanticDB](https://semanticdb.onrender.com)

The application is deployed on Render. The hosted version supports
vector search, algorithm benchmarking, visualization and other
database operations.

> Note: AI-powered document embedding and RAG currently require
> a locally running Ollama instance. Cloud AI support is planned.

A fully working Vector Database built from scratch in C++ with a web UI.
Implements HNSW, KD-Tree, and Brute Force search algorithms side-by-side, plus a RAG pipeline powered by a local LLM via Ollama.

The project brings together vector indexing, similarity search, dimensionality reduction and document retrieval all in one. It also has a RAG pipeline which uses locally running AI models (via Ollama).

The idea behind SemanticDB is to get to grips with the fundamental concepts of vector databases by actually implementing the search algorithm and the retrieval process rather than just using an existing vector DB.

Features

- HNSW Search: Graph based approximate nearest neighbour search.
- KD-Tree search: spatial partitioning for nearest neighbour search.
- Brute force search: an exact search across all the stored vectors.
- Multiple distance metrics: cosine, Euclidean and Manhattan.
- Algorithm benchmarking: benchmark the execution times of all three search algorithms.
- Vector visualisation: interactive 2D PCA scatter plot.
- Sample dataset: 20 pre-defined vectors of 16 dimensions each across four categories.
- Document Embeddings: Generate real 768 dimensional embeddings using Ollama.
- Document indexing: split up longer documents into overlapping chunks and store their embeddings.
- RAG Pipeline: Retrieve relevant document chunks and then use a local LLM to generate the answer.
- REST API: endpoints for vector ops, document management, search and benchmarking.
- Web Interface: A browser based interface for interacting with the database.

Architecture

SemanticDB has two primary workflows.

1. Vector Search

The vector search pipeline deals with inserting, indexing and retrieving vectors.

text

          Search Query
               |
               v
          Query Vector
               |
               v
        Vector Database
               |
       +-------+-------+
       |       |       |
       v       v       v
     HNSW   KD-Tree  Brute Force
       |       |       |
       +-------+-------+
               |
               v
       Distance Calculation
               |
               v
       Nearest Neighbors
               |
               v
         Search Results


2. Document Retrieval (RAG)

The document pipeline uses embeddings to fetch the relevant bits of information from the stored documents.

text

         Input Document
               |
               v
         Text Chunking
               |
               v
       Ollama Embeddings
               |
               v
       Document Vector Index
               |
               v
         User Question
               |
               v
       Question Embedding
               |
               v
        HNSW Retrieval
               |
               v
       Relevant Context
               |
               v
           Local LLM
               |
               v
         Generated Answer


Search Algorithms

SemanticDB implements three different nearest neighbour search approaches.

HNSW (Hierarchical Navigable Small World)

HNSW is a graph based approximate nearest neighbour search algorithm.

It maintains multiple graph layers, with the higher layers having fewer nodes and the lower layers having more nodes and more connections.

Search starts at the upper layer and works progressively down towards the more closely matching candidates. At the lowest layer a wider search is carried out to find the nearest neighbours.

The implementation includes:

- Multilayer graph construction.
- Randomised node layer assignment.
- Bidirectional graph connections.
- Greedy navigation.
- Beam-based candidate exploration.

KD-Tree

KD-Tree is a spatial indexing structure which recursively partitions the search space using different vector dimensions.

Each node is a partition of the vector space. During a search we traverse the relevant branches and prune those which can't possibly contain a closer result.

KD-Trees are generally more effective on lower dimensional data and their efficiency can deteriorate as the number of dimensions increases.

Brute Force

Brute force does an exhaustive comparison of the query vector against every stored vector.

It works out the distance for all the entries and returns the nearest ones.

Since every vector is looked at it gives a precise baseline against which to evaluate the other algorithms.

Distance Metrics

SemanticDB supports three distance metrics.

Metric | Description
Cosine Distance | Measures the difference in direction between two vectors.
Euclidean Distance | Calculates the straight line distance between two vectors.
Manhattan Distance | the sum of the absolute differences of coordinates.

The chosen metric will affect how similarity between vectors is calculated and can in turn affect the order of the results that are retrieved.

Vector Dataset and Visualization

The application starts with a predefined dataset containing:

- 20 sample vectors.
- 16 dimensions per vector.
- Four categories:
  - Computer Science
  - Mathematics
  - Food
  - Sports

A PCA based scatter plot projects the vectors into 2d.

This makes it far easier to visualise how the vectors are positioned in relation to each other and how the different categories form clusters in the vector space.

Document Embeddings and RAG

SemanticDB also supports the storage and searching of actual text documents.

Ollama is used to generate embeddings from document content.

Document Insertion

1. Provide a document title and its content.
2. Longer documents are broken down into chunks of approximately 250 words each (overlapping chunks).
3. Each chunk is passed to the embedding model.
4. The resulting 768 dimensional embedding is stored in the document index.

Question Answering

When a user submits a question:

1. The question is converted to an embedding.
2. HNSW retrieves the three most relevant document chunks.
3. The chunks are retrieved and collected as context.
4. The question and context are passed to the language model.
5. The model produces an answer from the retrieved content.

Models Used

Model | Purpose
nomic-embed-text | Generates text embeddings
llama3.2 | Generates responses using retrieved context

Both models run locally via Ollama.

Technology Stack

Technology | Purpose
C++17 | Database engine and search algorithms
GCC | C++ compiler
cpp-httplib | HTTP server
HTML5 | Frontend structure
CSS3 | UI styling
JavaScript | Frontend logic and API communication
Ollama | Local AI model integration
nomic-embed-text | Embedding generation
llama3.2 | Text generation

Project Structure

text

SemanticDB/
│
├── app.js          # Frontend logic and API communication
├── Dockerfile      # Container build and runtime configuration
├── httplib.h       # HTTP server library
├── index.html      # Main application interface
├── main.cpp        # Database engine, algorithms, API and RAG
├── README.md       # Project documentation
├── style.css       # Frontend styling
├── .dockerignore   # Files excluded from Docker build context
└── .gitignore      # Files excluded from Git version control


Getting Started

Prerequisites

Make sure the following are installed:

- Windows
- MSYS2 with the UCRT64 GCC toolchain
- Git
- Ollama

1. Clone the Repository

bash

git clone <repository-url>
cd SemanticDB


2. Download the Required Models

Download the embedding model:

bash

ollama pull nomic-embed-text


Download the language model:

bash

ollama pull llama3.2


3. Compile the Project

Run the following command from the project directory:

bash

g++ -std=c++17 -O2 main.cpp -o db -lws2_32


This produces the db.exe executable.

4. Start Ollama

Start the Ollama service:

bash

ollama serve


If Ollama is already running in the background then you can skip this step.

5. Run SemanticDB

Open a new terminal in the project directory and execute:

bash

./db


The server starts up on port 8080.

6. Open the Application

Open a browser and navigate to:

text

http://localhost:8080


Using the Application

Search

The Search section enables you to play with the pre-defined vector dataset.

- Enter a search concept.
- Select HNSW, KD-Tree or Brute Force.
- Select a distance metric.
- Carry out a search to find the nearest neighbours.
- Compare all three algorithms.
- View the corresponding vectors in the PCA plot.

Documents

The Documents section enables you to enter your own text.

- Enter a document title.
- Paste the document content here.
- Generate embeddings via Ollama.
- Store the resulting chunks in the document index.

Ask AI

The Ask AI section provides question answering over the indexed documents.

- Enter a question relating to your stored documents.
- Submit the query.
- Get the most relevant chunks.
- Use the local language model to generate an answer.
- Check the context used during the generation of the answer.

REST API

SemanticDB exposes HTTP endpoints at:

text

http://localhost:8080


Vector Endpoints

Method | Endpoint | Description
GET | /search | Search for nearest vectors
POST | /insert | Insert a vector
DELETE | /delete/:id | Delete a vector
GET | /items | Retrieve all stored vectors
GET | /benchmark | Compare search algorithms
GET | /hnsw-info | Retrieve HNSW index information
GET | /stats | Retrieve database statistics

Document Endpoints

Method | Endpoint | Description
POST | /doc/insert | Insert and embed a document
GET | /doc/list | List stored documents
DELETE | /doc/delete/:id | Delete a document chunk
POST | /doc/ask | Execute a RAG query
GET | /status | Check Ollama and model status

Example: Vector Search

bash

curl "http://localhost:8080/search?v=0.9,0.8,0.7,0.6,0.1,0.1,0.1,0.1,0.1,0.1,0.1,0.1,0.1,0.1,0.1,0.1&k=3&metric=cosine&algo=hnsw"


Example: Ask a Question

bash

curl -X POST http://localhost:8080/doc/ask \
  -H "Content-Type: application/json" \
  -d '{"question":"What is dynamic programming?","k":3}'


