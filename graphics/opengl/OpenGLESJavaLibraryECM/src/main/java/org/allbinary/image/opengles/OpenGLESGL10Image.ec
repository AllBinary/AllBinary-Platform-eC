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
import "ByteBuffer"
import "ByteOrder"
import "FloatBuffer"
import "OpenGLESImageDraw"
import "GLUtil"
import "DisplayInfoSingleton"
import "OpenGLESImageProperties"
import "OpenGLESImageProcessor"
import "GL10"
import "Image"
import "PlatformBitmapBaseFactory"
import "PlatformTextureBaseFactory"
import "OpenGLLogUtil"
import "GL"

public class OpenGLESGL10Image : OpenGLESImage
{
public:
   FloatBuffer textureVertexFloatBuffer;
   OpenGLESImageDraw realOpenGLESImageDraw;
   OpenGLESImageDraw openGLESImageDraw;

   void jfields_OpenGLESGL10Image()
   {
    
    
    this.textureVertexFloatBuffer = ByteBuffer_allocateDirect(4 * 4 * 2).order(ByteOrder_nativeOrder()).asFloatBuffer();
    
        
        
        
        this.realOpenGLESImageDraw = null /* Java anonymous class of OpenGLESImageDraw: not converted */;
    this.openGLESImageDraw = OpenGLESImageDraw_getInstance();
   }
   OpenGLESGL10Image jinit_OpenGLESGL10Image_3(Image image, PlatformBitmapBaseFactory bitmapFactory, PlatformTextureBaseFactory textureFactory)
   {
      {
        jinit_OpenGLESImage_3(image, bitmapFactory, textureFactory);
        jfields_OpenGLESGL10Image();
        this.initVertices();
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
      OpenGLLogUtil jtemp7;
        JObject gl10;
        gl10 = ((JObject)(gl));
        if (OpenGLESImage::initTexture(gl10)) {
            this.textureFactory.load(gl10, (GL10_jclinit(), GL10_GL_TEXTURE_2D), 0, this, 0, true);
            ((void (*)(void *, int))JR_method(gl10, "glDisable"))(gl10, (GL10_jclinit(), GL10_GL_TEXTURE_2D));
            this.openGLESImageDraw = this.realOpenGLESImageDraw;
            jtemp7 = OpenGLLogUtil_getInstance();
            jtemp7.logError_2(gl10, this);
        }
   }
   virtual void drawRegion(JObject gl, int viewHeight, float x_src, float y_src, float width, float height, int x, int y, int z)
   {
        this.openGLESImageDraw.drawRegion(gl, viewHeight, x_src, y_src, width, height, x, y, z);
   }
   virtual void draw(JObject gl, int x, int y, int z)
   {
        this.openGLESImageDraw.draw(gl, x, y, z);
   }
};


void OpenGLESGL10Image_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


