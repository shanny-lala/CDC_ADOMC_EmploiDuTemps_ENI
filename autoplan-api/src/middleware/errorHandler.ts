import { Request, Response, NextFunction } from 'express';
import winston from 'winston';

export const logger = winston.createLogger({
  level: 'info',
  format: winston.format.combine(
    winston.format.timestamp(),
    winston.format.json()
  ),
  transports: [
    new winston.transports.Console({
      format: winston.format.simple(),
    }),
  ],
});

export const errorHandler = (err: any, req: Request, res: Response, next: NextFunction) => {
  logger.error(`${err.name}: ${err.message}`, { stack: err.stack, path: req.path });

  if (err.name === 'PrismaClientKnownRequestError') {
    return res.status(400).json({ error: 'Database constraint violation', code: err.code });
  }

  res.status(500).json({ error: 'Internal Server Error' });
};
