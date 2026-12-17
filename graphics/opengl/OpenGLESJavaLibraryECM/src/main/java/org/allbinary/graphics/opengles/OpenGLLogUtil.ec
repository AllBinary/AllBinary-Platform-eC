// Generated Code Do Not Modify
// package org.allbinary.graphics.opengles
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "GL10"
import "StringMaker"
import "OpenGLStrings"
import "ForcedLogUtil"
import "PreLogUtil"
import "Image"

public class OpenGLLogUtil : JObject
{
public:
   JString MAX_TEXTURE;
   JString LOG_ERROR;
   JString IMAGE;

   void jfields_OpenGLLogUtil()
   {
    this.MAX_TEXTURE = JR_lit(" Max Texture Size: ");
    this.LOG_ERROR = JR_lit("logError");
    this.IMAGE = JR_lit(" Image: ");
   }

   OpenGLLogUtil jinit_OpenGLLogUtil_0()
   {
      jinit_JObject_0();
      jfields_OpenGLLogUtil();
      return this;
   }
   virtual void logError_1(JObject gl)
   {
      OpenGLStrings jtemp1;
      OpenGLStrings jtemp2;
        int error;
        error = ((int (*)(void *))JR_method(gl, "glGetError"))(gl);
        if (error != (GL10_jclinit(), GL10_GL_NO_ERROR)) {
            StringMaker stringBuffer;
            stringBuffer = (StringMaker { }).jinit_StringMaker_0();
            jtemp1 = OpenGLStrings_getInstance();
            stringBuffer.append(jtemp1.GL_ERROR_LABEL);
            stringBuffer.appendint(error);
            if (error == 1281) {
                int * maxTextureSize;
                stringBuffer.append(this.MAX_TEXTURE);
                maxTextureSize = ((int *) JR_newArray(sizeof(int), 1));
                ((void (*)(void *, int, void *, int))JR_method(gl, "glGetIntegerv_3"))(gl, (GL10_jclinit(), GL10_GL_MAX_TEXTURE_SIZE), (void *)(maxTextureSize), 0);
                stringBuffer.appendint(maxTextureSize[JR_index((void *)(maxTextureSize), 0)]);
            }
            if (error == 1280) {
                jtemp2 = OpenGLStrings_getInstance();
                PreLogUtil_put(stringBuffer.toString(), this, jtemp2.SET);
            } else {
                ForcedLogUtil_log(stringBuffer.toString(), this);
            }
        }
   }
   virtual void logError_2(JObject gl, Image image)
   {
      OpenGLStrings jtemp3;
        int error;
        error = ((int (*)(void *))JR_method(gl, "glGetError"))(gl);
        if (error != (GL10_jclinit(), GL10_GL_NO_ERROR)) {
            StringMaker stringBuffer;
            stringBuffer = (StringMaker { }).jinit_StringMaker_0();
            jtemp3 = OpenGLStrings_getInstance();
            stringBuffer.append(jtemp3.GL_ERROR_LABEL);
            stringBuffer.appendint(error);
            if (error == 1281) {
                int * maxTextureSize;
                stringBuffer.append(this.MAX_TEXTURE);
                maxTextureSize = ((int *) JR_newArray(sizeof(int), 1));
                ((void (*)(void *, int, void *, int))JR_method(gl, "glGetIntegerv_3"))(gl, (GL10_jclinit(), GL10_GL_MAX_TEXTURE_SIZE), (void *)(maxTextureSize), 0);
                stringBuffer.appendint(maxTextureSize[JR_index((void *)(maxTextureSize), 0)]);
            }
            stringBuffer.append(this.IMAGE);
            stringBuffer.append(image.toString());
            PreLogUtil_put(stringBuffer.toString(), this, this.LOG_ERROR);
        }
   }
};

OpenGLLogUtil OpenGLLogUtil_instance;

void OpenGLLogUtil_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   OpenGLLogUtil_instance = (OpenGLLogUtil { }).jinit_OpenGLLogUtil_0();
}

OpenGLLogUtil OpenGLLogUtil_getInstance()
{
        return (OpenGLLogUtil_jclinit(), OpenGLLogUtil_instance);
}


