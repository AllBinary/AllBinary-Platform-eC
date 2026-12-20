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
// package org.allbinary.image.opengles
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "OpenGLESImage"
import "GLUtil"
import "ByteBuffer"
import "ByteOrder"
import "FloatBuffer"
import "Image"
import "PlatformBitmapBaseFactory"
import "PlatformTextureBaseFactory"
import "GL10"
import "OpenGLLogUtil"
import "GL"
import "DisplayInfoSingleton"

//This is not actually VBO impl
public class OpenGLESGL11VBOImage : OpenGLESImage
{
public:
   GLUtil glUtil;
   FloatBuffer textureVertexFloatBuffer;
   float * regionRectangleFloatArray;
   FloatBuffer regionRectangleVertexFloatBuffer;
   float * regionTextureRectangleFloatArray;
   FloatBuffer regionTextureVertexFloatBuffer;

   void jfields_OpenGLESGL11VBOImage()
   {
    this.glUtil = GLUtil_getInstance();
    
    
    this.textureVertexFloatBuffer = ByteBuffer_allocateDirect(4 * 4 * 2).order(ByteOrder_nativeOrder()).asFloatBuffer();
    this.regionRectangleFloatArray = ((float *) JR_arrayOfDouble(sizeof(float), 12, 0.0f, 0.0f, 0.0f, 0.0f, 0.0f, 0.0f, 0.0f, 0.0f, 0.0f, 0.0f, 0.0f, 0.0f));
    
    
    this.regionRectangleVertexFloatBuffer = ByteBuffer_allocateDirect(4 * 4 * 3).order(ByteOrder_nativeOrder()).asFloatBuffer();
    this.regionTextureRectangleFloatArray = ((float *) JR_newArray(sizeof(float), 8));
    
    
    this.regionTextureVertexFloatBuffer = ByteBuffer_allocateDirect(4 * 4 * 2).order(ByteOrder_nativeOrder()).asFloatBuffer();
   }
   OpenGLESGL11VBOImage jinit_OpenGLESGL11VBOImage_3(Image image, PlatformBitmapBaseFactory bitmapFactory, PlatformTextureBaseFactory textureFactory)
   {
      {
        jinit_OpenGLESImage_3(image, bitmapFactory, textureFactory);
        jfields_OpenGLESGL11VBOImage();
        this.initVertices();
        this.regionRectangleVertexFloatBuffer.putBuffer(FloatBuffer_wrap((void *)(this.regionRectangleFloatArray)));
        this.regionTextureVertexFloatBuffer.putBuffer(FloatBuffer_wrap((void *)(this.regionTextureRectangleFloatArray)));
      }
      return this;
   }
   virtual void initVertices()
   {
        this.textureVertexFloatBuffer.put(0.0f);
        this.textureVertexFloatBuffer.put(1.0f);
        this.textureVertexFloatBuffer.put(1.0f);
        this.textureVertexFloatBuffer.put(1.0f);
        this.textureVertexFloatBuffer.put(0.0f);
        this.textureVertexFloatBuffer.put(0.0f);
        this.textureVertexFloatBuffer.put(1.0f);
        this.textureVertexFloatBuffer.put(0.0f);
        this.textureVertexFloatBuffer.rewind();
   }
   virtual void set_(JObject gl)
   {
      OpenGLLogUtil jtemp3;
        JObject gl10;
        gl10 = ((JObject)(gl));
        if (OpenGLESImage::initTexture(gl10)) {
            this.textureFactory.load(gl10, (GL10_jclinit(), GL10_GL_TEXTURE_2D), 0, this, 0, true);
            ((void (*)(void *, int))JR_method(gl10, "glDisable"))(gl10, (GL10_jclinit(), GL10_GL_TEXTURE_2D));
            jtemp3 = OpenGLLogUtil_getInstance();
            jtemp3.logError_2(gl10, this);
        }
   }
   virtual void drawRegion(JObject gl, int viewHeight, float x_src, float y_src, float width, float height, int x, int y, int z)
   {
        this.regionRectangleFloatArray[JR_index((void *)(this.regionRectangleFloatArray), 0)] = ((float) x);
        this.regionRectangleFloatArray[JR_index((void *)(this.regionRectangleFloatArray), 7)] = ((float) (viewHeight - y));
        this.regionRectangleFloatArray[JR_index((void *)(this.regionRectangleFloatArray), 1)] = this.regionRectangleFloatArray[JR_index((void *)(this.regionRectangleFloatArray), 7)] - height;
        this.regionRectangleFloatArray[JR_index((void *)(this.regionRectangleFloatArray), 3)] = ((float) x) + width;
        this.regionRectangleFloatArray[JR_index((void *)(this.regionRectangleFloatArray), 4)] = this.regionRectangleFloatArray[JR_index((void *)(this.regionRectangleFloatArray), 1)];
        this.regionRectangleFloatArray[JR_index((void *)(this.regionRectangleFloatArray), 6)] = ((float) x);
        this.regionRectangleFloatArray[JR_index((void *)(this.regionRectangleFloatArray), 9)] = this.regionRectangleFloatArray[JR_index((void *)(this.regionRectangleFloatArray), 3)];
        this.regionRectangleFloatArray[JR_index((void *)(this.regionRectangleFloatArray), 10)] = this.regionRectangleFloatArray[JR_index((void *)(this.regionRectangleFloatArray), 7)];
        this.regionTextureRectangleFloatArray[JR_index((void *)(this.regionTextureRectangleFloatArray), 0)] = x_src / ((float) this.getWidth_0());
        this.regionTextureRectangleFloatArray[JR_index((void *)(this.regionTextureRectangleFloatArray), 1)] = (y_src + height) / ((float) this.getHeight_0());
        this.regionTextureRectangleFloatArray[JR_index((void *)(this.regionTextureRectangleFloatArray), 2)] = (x_src + width) / ((float) this.getWidth_0());
        this.regionTextureRectangleFloatArray[JR_index((void *)(this.regionTextureRectangleFloatArray), 3)] = this.regionTextureRectangleFloatArray[JR_index((void *)(this.regionTextureRectangleFloatArray), 1)];
        this.regionTextureRectangleFloatArray[JR_index((void *)(this.regionTextureRectangleFloatArray), 4)] = this.regionTextureRectangleFloatArray[JR_index((void *)(this.regionTextureRectangleFloatArray), 0)];
        this.regionTextureRectangleFloatArray[JR_index((void *)(this.regionTextureRectangleFloatArray), 5)] = y_src / ((float) this.getHeight_0());
        this.regionTextureRectangleFloatArray[JR_index((void *)(this.regionTextureRectangleFloatArray), 6)] = this.regionTextureRectangleFloatArray[JR_index((void *)(this.regionTextureRectangleFloatArray), 2)];
        this.regionTextureRectangleFloatArray[JR_index((void *)(this.regionTextureRectangleFloatArray), 7)] = this.regionTextureRectangleFloatArray[JR_index((void *)(this.regionTextureRectangleFloatArray), 5)];
        this.glUtil.position(this.regionRectangleVertexFloatBuffer, 0);
        ((void (*)(void *, int, int, int, void *))JR_method(gl, "glVertexPointer"))(gl, 3, (GL10_jclinit(), GL10_GL_FLOAT), 0, this.regionRectangleVertexFloatBuffer);
        ((void (*)(void *, int))JR_method(gl, "glEnableClientState"))(gl, (GL10_jclinit(), GL10_GL_VERTEX_ARRAY));
        ((void (*)(void *, int))JR_method(gl, "glEnable"))(gl, (GL10_jclinit(), GL10_GL_TEXTURE_2D));
        ((void (*)(void *, int, int))JR_method(gl, "glBindTexture"))(gl, (GL10_jclinit(), GL10_GL_TEXTURE_2D), this.openGLESImageProperties.textureID);
        ((void (*)(void *, int))JR_method(gl, "glEnableClientState"))(gl, (GL10_jclinit(), GL10_GL_TEXTURE_COORD_ARRAY));
        this.glUtil.position(this.regionTextureVertexFloatBuffer, 0);
        ((void (*)(void *, int, int, int, void *))JR_method(gl, "glTexCoordPointer"))(gl, 2, (GL10_jclinit(), GL10_GL_FLOAT), 0, this.regionTextureVertexFloatBuffer);
        ((void (*)(void *, int, int, int))JR_method(gl, "glDrawArrays"))(gl, (GL10_jclinit(), GL10_GL_TRIANGLE_STRIP), 0, 4);
        ((void (*)(void *, int))JR_method(gl, "glDisableClientState"))(gl, (GL10_jclinit(), GL10_GL_VERTEX_ARRAY));
        ((void (*)(void *, int))JR_method(gl, "glDisableClientState"))(gl, (GL10_jclinit(), GL10_GL_TEXTURE_COORD_ARRAY));
        ((void (*)(void *, int))JR_method(gl, "glDisable"))(gl, (GL10_jclinit(), GL10_GL_TEXTURE_2D));
   }
   virtual void draw(JObject gl, int x, int y, int z)
   {
      DisplayInfoSingleton jtemp8;
        this.regionRectangleFloatArray[JR_index((void *)(this.regionRectangleFloatArray), 0)] = ((float) x);
        jtemp8 = DisplayInfoSingleton_getInstance();
        this.regionRectangleFloatArray[JR_index((void *)(this.regionRectangleFloatArray), 7)] = ((float) (jtemp8.getLastHeight() - y));
        this.regionRectangleFloatArray[JR_index((void *)(this.regionRectangleFloatArray), 1)] = this.regionRectangleFloatArray[JR_index((void *)(this.regionRectangleFloatArray), 7)] - ((float) this.getHeight_0());
        this.regionRectangleFloatArray[JR_index((void *)(this.regionRectangleFloatArray), 3)] = ((float) (x + this.getWidth_0()));
        this.regionRectangleFloatArray[JR_index((void *)(this.regionRectangleFloatArray), 4)] = this.regionRectangleFloatArray[JR_index((void *)(this.regionRectangleFloatArray), 1)];
        this.regionRectangleFloatArray[JR_index((void *)(this.regionRectangleFloatArray), 6)] = ((float) x);
        this.regionRectangleFloatArray[JR_index((void *)(this.regionRectangleFloatArray), 9)] = this.regionRectangleFloatArray[JR_index((void *)(this.regionRectangleFloatArray), 3)];
        this.regionRectangleFloatArray[JR_index((void *)(this.regionRectangleFloatArray), 10)] = this.regionRectangleFloatArray[JR_index((void *)(this.regionRectangleFloatArray), 7)];
        this.glUtil.position(this.regionRectangleVertexFloatBuffer, 0);
        ((void (*)(void *, int, int, int, void *))JR_method(gl, "glVertexPointer"))(gl, 3, (GL10_jclinit(), GL10_GL_FLOAT), 0, this.regionRectangleVertexFloatBuffer);
        ((void (*)(void *, int))JR_method(gl, "glEnableClientState"))(gl, (GL10_jclinit(), GL10_GL_VERTEX_ARRAY));
        ((void (*)(void *, int))JR_method(gl, "glEnable"))(gl, (GL10_jclinit(), GL10_GL_TEXTURE_2D));
        ((void (*)(void *, int, int))JR_method(gl, "glBindTexture"))(gl, (GL10_jclinit(), GL10_GL_TEXTURE_2D), this.openGLESImageProperties.textureID);
        ((void (*)(void *, int))JR_method(gl, "glEnableClientState"))(gl, (GL10_jclinit(), GL10_GL_TEXTURE_COORD_ARRAY));
        this.glUtil.position(this.textureVertexFloatBuffer, 0);
        ((void (*)(void *, int, int, int, void *))JR_method(gl, "glTexCoordPointer"))(gl, 2, (GL10_jclinit(), GL10_GL_FLOAT), 0, this.textureVertexFloatBuffer);
        ((void (*)(void *, int, int, int))JR_method(gl, "glDrawArrays"))(gl, (GL10_jclinit(), GL10_GL_TRIANGLE_STRIP), 0, 4);
        ((void (*)(void *, int))JR_method(gl, "glDisableClientState"))(gl, (GL10_jclinit(), GL10_GL_VERTEX_ARRAY));
        ((void (*)(void *, int))JR_method(gl, "glDisableClientState"))(gl, (GL10_jclinit(), GL10_GL_TEXTURE_COORD_ARRAY));
        ((void (*)(void *, int))JR_method(gl, "glDisable"))(gl, (GL10_jclinit(), GL10_GL_TEXTURE_2D));
   }
};


void OpenGLESGL11VBOImage_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


