import axios from 'axios';
import { env } from '../config/env';

export class SolverService {
  static async solve(payload: any) {
    try {
      const response = await axios.post(`${env.CSP_SOLVER_URL}/solve`, payload, {
        timeout: parseInt(env.CSP_TIMEOUT_MS, 10),
      });
      return response.data;
    } catch (error: any) {
      if (error.response) {
        throw new Error(`Solver API Error: ${JSON.stringify(error.response.data)}`);
      } else if (error.request) {
        throw new Error('Solver API Unreachable (Timeout or Connection Refused)');
      } else {
        throw new Error(`Solver Error: ${error.message}`);
      }
    }
  }
}
