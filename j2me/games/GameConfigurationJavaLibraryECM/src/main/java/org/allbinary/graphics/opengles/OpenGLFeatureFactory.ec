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
// package org.allbinary.graphics.opengles
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "OpenGLFeature"

public class OpenGLFeatureFactory : JObject
{
public:
   OpenGLFeature OPENGL_OPTIONS;
   OpenGLFeature OPENGL;
   OpenGLFeature OPENGL_SURFACE_VIEW;
   OpenGLFeature OPENGL_2D;
   OpenGLFeature OPENGL_3D;
   OpenGLFeature OPENGL_2D_AND_3D;
   OpenGLFeature OPENGL_AUTO_SELECT;
   OpenGLFeature OPENGL_MINIMUM;
   OpenGLFeature OPENGL_AS_GAME_THREAD;
   OpenGLFeature OPENGL_AND_GAME_HAVE_DIFFERENT_THREADS;
   OpenGLFeature IMAGE_COLOR_DEPTH_4444;
   OpenGLFeature IMAGE_COLOR_DEPTH_8888;
   OpenGLFeature IMAGE_COLOR_DEPTH_565;
   OpenGLFeature OPENGL_COLOR_DEPTH_4444;
   OpenGLFeature OPENGL_COLOR_DEPTH_8888;
   OpenGLFeature OPENGL_COLOR_DEPTH_565;
   OpenGLFeature OPENGL_DRAW_TEXTURE;
   OpenGLFeature OPENGL_VERTEX_BUFFER_OBJECT;
   OpenGLFeature OPENGL_SIMPLE_OBJECT3D_PROCESSOR;
   OpenGLFeature OPENGL_COMPLEX_OBJECT3D_PROCESSOR;
   OpenGLFeature OPENGL_SIMPLE_TEXTURE_PROCESSOR;
   OpenGLFeature OPENGL_COMPLEX_TEXTURE_PROCESSOR;

   void jfields_OpenGLFeatureFactory()
   {
    this.OPENGL_OPTIONS = (OpenGLFeature { }).jinit_OpenGLFeature_1(JR_lit("OpenGL Options"));
    this.OPENGL = (OpenGLFeature { }).jinit_OpenGLFeature_1(JR_lit("OpenGL"));
    this.OPENGL_SURFACE_VIEW = (OpenGLFeature { }).jinit_OpenGLFeature_1(JR_lit("GLSurfaceView"));
    this.OPENGL_2D = (OpenGLFeature { }).jinit_OpenGLFeature_1(JR_lit("OpenGL 2D"));
    this.OPENGL_3D = (OpenGLFeature { }).jinit_OpenGLFeature_1(JR_lit("OpenGL 3D"));
    this.OPENGL_2D_AND_3D = (OpenGLFeature { }).jinit_OpenGLFeature_1(JR_lit("OpenGL 2D/3D"));
    this.OPENGL_AUTO_SELECT = (OpenGLFeature { }).jinit_OpenGLFeature_1(JR_lit("Auto Select"));
    this.OPENGL_MINIMUM = (OpenGLFeature { }).jinit_OpenGLFeature_1(JR_lit("Minimum"));
    this.OPENGL_AS_GAME_THREAD = (OpenGLFeature { }).jinit_OpenGLFeature_1(JR_lit("As game thread"));
    this.OPENGL_AND_GAME_HAVE_DIFFERENT_THREADS = (OpenGLFeature { }).jinit_OpenGLFeature_1(JR_lit("As different threads"));
    this.IMAGE_COLOR_DEPTH_4444 = (OpenGLFeature { }).jinit_OpenGLFeature_1(JR_lit("4444"));
    this.IMAGE_COLOR_DEPTH_8888 = (OpenGLFeature { }).jinit_OpenGLFeature_1(JR_lit("8888"));
    this.IMAGE_COLOR_DEPTH_565 = (OpenGLFeature { }).jinit_OpenGLFeature_1(JR_lit("565"));
    this.OPENGL_COLOR_DEPTH_4444 = (OpenGLFeature { }).jinit_OpenGLFeature_1(JR_lit("4444"));
    this.OPENGL_COLOR_DEPTH_8888 = (OpenGLFeature { }).jinit_OpenGLFeature_1(JR_lit("8888"));
    this.OPENGL_COLOR_DEPTH_565 = (OpenGLFeature { }).jinit_OpenGLFeature_1(JR_lit("565"));
    this.OPENGL_DRAW_TEXTURE = (OpenGLFeature { }).jinit_OpenGLFeature_1(JR_lit("GL_OES_draw_texture"));
    this.OPENGL_VERTEX_BUFFER_OBJECT = (OpenGLFeature { }).jinit_OpenGLFeature_1(JR_lit("vertex_buffer_object"));
    this.OPENGL_SIMPLE_OBJECT3D_PROCESSOR = (OpenGLFeature { }).jinit_OpenGLFeature_1(JR_lit("Simple Object3d Processor"));
    this.OPENGL_COMPLEX_OBJECT3D_PROCESSOR = (OpenGLFeature { }).jinit_OpenGLFeature_1(JR_lit("Complex Object3d Processor"));
    this.OPENGL_SIMPLE_TEXTURE_PROCESSOR = (OpenGLFeature { }).jinit_OpenGLFeature_1(JR_lit("Simple Texture Processor"));
    this.OPENGL_COMPLEX_TEXTURE_PROCESSOR = (OpenGLFeature { }).jinit_OpenGLFeature_1(JR_lit("Complex Texture Processor"));
   }
   OpenGLFeatureFactory jinit_OpenGLFeatureFactory_0()
   {
      jinit_JObject_0();
      jfields_OpenGLFeatureFactory();
      {
      }
      return this;
   }
};

OpenGLFeatureFactory OpenGLFeatureFactory_instance;

void OpenGLFeatureFactory_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   OpenGLFeatureFactory_instance = (OpenGLFeatureFactory { }).jinit_OpenGLFeatureFactory_0();
}

OpenGLFeatureFactory OpenGLFeatureFactory_getInstance()
{
        return (OpenGLFeatureFactory_jclinit(), OpenGLFeatureFactory_instance);
}


