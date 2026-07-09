import type { Role } from "../../generated/prisma/enums.ts";

declare module 'zod' {
  const z: any;
  namespace z {
    // helper type used as `z.infer<typeof schema>`
    type infer<T> = any;
  }
  export { z };
}

declare module '@prisma/client' {
  export * from '../../generated/prisma/client.js';
}


declare module 'express' {
  interface Request {
    user?: { id: string; role: Role; };
  }
}