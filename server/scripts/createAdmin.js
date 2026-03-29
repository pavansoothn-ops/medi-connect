import bcrypt from 'bcryptjs';
import { MongoClient } from 'mongodb';
import dotenv from 'dotenv';
dotenv.config();

const MONGODB_URI = process.env.MONGODB_URI || 'mongodb://localhost:27017/mediconnect';

async function createAdmin() {
  const client = new MongoClient(MONGODB_URI);
  try {
    await client.connect();
    const db = client.db();
    
    const email = 'admin@medi.com';
    const existing = await db.collection('users').findOne({ email });
    
    if (existing) {
      console.log(`User already exists: ${email} (role: ${existing.role})`);
    } else {
      const hash = await bcrypt.hash('Admin@123', 10);
      await db.collection('users').insertOne({
        name: 'Admin',
        email,
        password: hash,
        role: 'admin',
        status: 'active',
        createdAt: new Date()
      });
      console.log('✅ Admin user created!');
      console.log('   Email:    admin@medi.com');
      console.log('   Password: Admin@123');
      console.log('   Role:     admin');
    }

    // Also list existing users
    const users = await db.collection('users').find({}, { projection: { email: 1, role: 1, status: 1 } }).toArray();
    console.log('\nAll users in DB:');
    users.forEach(u => console.log(`  - ${u.email} [${u.role}] status: ${u.status || 'N/A'}`));
    
  } catch (err) {
    console.error('Error:', err.message);
  } finally {
    await client.close();
  }
}

createAdmin();
