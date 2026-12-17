/*
 *
 * AllBinary Open License Version 1
 * Copyright (c) 2011 AllBinary
 * 
 * By agreeing to this license you and any business entity you represent are
 * legally bound to the AllBinary Open License Version 1 legal agreement.
 * 
 * You may obtain the AllBinary Open License Version 1 legal agreement from
 * AllBinary or the root directory of AllBinary's AllBinary Platform repository.
 * 
 * Created By: Travis Berthelot
 *   
 */
// Generated Code Do Not Modify
// package org.allbinary.opengles
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "ByteBuffer"
import "FloatBuffer"
import "ByteOrder"
import "Buffer"

public class GLUtil : JObject
{
public:
   int BYTES_PER_FLOAT;
   FloatBuffer NULL_FLOAT_BUFFER;

   void jfields_GLUtil()
   {
    this.BYTES_PER_FLOAT = 4;
    
    this.NULL_FLOAT_BUFFER = ByteBuffer_allocateDirect(0).asFloatBuffer();
   }

   GLUtil jinit_GLUtil_0()
   {
      jinit_JObject_0();
      jfields_GLUtil();
      return this;
   }
   virtual FloatBuffer makeFloatBuffer3(float p_a, float p_b, float p_c)
   {
        ByteBuffer b;
        FloatBuffer buffer;
        b = ByteBuffer_allocateDirect(3 * this.BYTES_PER_FLOAT);
        b.order(ByteOrder_nativeOrder());
        buffer = b.asFloatBuffer();
        buffer.put(p_a);
        buffer.put(p_b);
        buffer.put(p_c);
        this.position(buffer, 0);
        return buffer;
   }
   virtual FloatBuffer makeFloatBuffer4(float p_a, float p_b, float p_c, float p_d)
   {
        ByteBuffer b;
        FloatBuffer buffer;
        b = ByteBuffer_allocateDirect(4 * this.BYTES_PER_FLOAT);
        b.order(ByteOrder_nativeOrder());
        buffer = b.asFloatBuffer();
        buffer.put(p_a);
        buffer.put(p_b);
        buffer.put(p_c);
        buffer.put(p_d);
        this.position(buffer, 0);
        return buffer;
   }
   virtual FloatBuffer makeFloatBuffer(ByteBuffer byteBuffer)
   {
        ByteBuffer b;
        FloatBuffer buffer;
        int unsigned_;
        float v;
        b = ByteBuffer_allocateDirect(byteBuffer.limit() * this.BYTES_PER_FLOAT);
        b.order(ByteOrder_nativeOrder());
        buffer = b.asFloatBuffer();
        unsigned_ = 0;
        v = 0.0f;
        while (byteBuffer.hasRemaining()) {
            unsigned_ = (((int) byteBuffer.get_())) & 0xFF;
            v = (((float) unsigned_)) / 255.0f;
            buffer.put(v);
        }
        this.position(buffer, 0);
        return buffer;
   }
   virtual Buffer position(Buffer buffer, int newPosition)
   {
        return buffer.positionTo(newPosition);
   }
   virtual void rotateUVs(float * uvs, float angleDegrees, float pivotU, float pivotV)
   {
        double angleRad;
        double cosA;
        double sinA;
        angleRad = ((((double) angleDegrees)) * 3.14159265358979323846 / 180.0);
        cosA = cos(angleRad);
        sinA = sin(angleRad);
        { int i; for (i = 0; i < JR_len(uvs); i += 2) {
            float u;
            float v;
            float du;
            float dv;
            float ru;
            float rv;
            u = uvs[JR_index((void *)(uvs), i)];
            v = uvs[JR_index((void *)(uvs), i + 1)];
            du = u - pivotU;
            dv = v - pivotV;
            ru = ((float) (((double) du) * cosA - ((double) dv) * sinA)) + pivotU;
            rv = ((float) (((double) du) * sinA + ((double) dv) * cosA)) + pivotV;
            uvs[JR_index((void *)(uvs), i)] = ru;
            uvs[JR_index((void *)(uvs), i + 1)] = rv;
        } }
   }
};

GLUtil GLUtil_instance;

void GLUtil_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   GLUtil_instance = (GLUtil { }).jinit_GLUtil_0();
}

GLUtil GLUtil_getInstance()
{
        return (GLUtil_jclinit(), GLUtil_instance);
}


