import express from 'express';
import helmet from 'helmet';
import cors from 'cors';
import rateLimit from 'express-rate-limit';

import { env } from './config/env';
import { errorHandler, logger } from './middleware/errorHandler';
import { setupSwagger } from './swagger/openapi';

import authRoutes from './routes/auth';
import groupesRoutes from './routes/groupes';
import enseignantsRoutes from './routes/enseignants';
import sallesRoutes from './routes/salles';
import matieresRoutes from './routes/matieres';
import attributionsRoutes from './routes/attributions';
import solverRoutes from './routes/solver';
import planningsRoutes from './routes/plannings';

const app = express();

// Security Middlewares
app.use(helmet({ contentSecurityPolicy: false }));
app.use(cors({ origin: '*' })); // Configure properly in production
app.use(express.json());

// Rate Limiting
const limiter = rateLimit({
  windowMs: 1 * 60 * 1000, // 1 minute
  max: 100, // limit each IP to 100 requests per windowMs
});
app.use(limiter);

// Setup Swagger
setupSwagger(app);

// Routes
app.use('/api/auth', authRoutes);
app.use('/api/groupes', groupesRoutes);
app.use('/api/enseignants', enseignantsRoutes);
app.use('/api/salles', sallesRoutes);
app.use('/api/matieres', matieresRoutes);
app.use('/api/attributions', attributionsRoutes);
app.use('/api/solver', solverRoutes);
app.use('/api/plannings', planningsRoutes);

// Health check
app.get('/health', (req, res) => {
  res.json({ status: 'ok', time: new Date() });
});

// Error handling middleware
app.use(errorHandler);

// Start server
const PORT = parseInt(env.PORT, 10);
app.listen(PORT, '0.0.0.0', () => {
  logger.info(`Server running on http://localhost:${PORT}`);
  logger.info(`Swagger docs available at http://localhost:${PORT}/api/docs`);
});
