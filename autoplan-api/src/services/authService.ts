import jwt from 'jsonwebtoken';
import { env } from '../config/env';

export class AuthService {
  static generateTokens(user: { id: string; role: string }) {
    const payload = { id: user.id, role: user.role };

    const accessToken = jwt.sign(payload, env.JWT_SECRET, {
      expiresIn: env.JWT_EXPIRES_IN,
    });

    const refreshToken = jwt.sign(payload, env.JWT_REFRESH_SECRET, {
      expiresIn: env.JWT_REFRESH_EXPIRES_IN,
    });

    return { accessToken, refreshToken };
  }

  static verifyRefreshToken(token: string) {
    try {
      return jwt.verify(token, env.JWT_REFRESH_SECRET) as { id: string; role: string };
    } catch (err) {
      return null;
    }
  }
}
