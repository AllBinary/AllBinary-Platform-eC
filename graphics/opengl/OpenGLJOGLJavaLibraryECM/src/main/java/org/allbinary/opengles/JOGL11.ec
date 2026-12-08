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
import "JOGL10"
import "GL11"
import "GL2"
import "GL"
import "Buffer"
import "FloatBuffer"
import "IntBuffer"

//JOGLEToKhronosGL11
public class JOGL11 : JOGL10
{
public:
   GL2 gl11;

   bool jimplements(const char * jname)
   {
      return !strcmp(jname, "GL11") || !strcmp(jname, "GL10") || !strcmp(jname, "GL") || JOGL10::jimplements(jname);
   }
   JOGL11 jinit_JOGL11_1(JObject gl)
   {
      {
        jinit_JOGL11_2(gl, ((GL2)(gl)));
      }
      return this;
   }
   JOGL11 jinit_JOGL11_2(JObject gl, GL2 gl2)
   {
      {
        jinit_JOGL10_2(gl, gl2);
        this.gl11 = this.getJOGLGL();
      }
      return this;
   }
   virtual void glBindBuffer(int target, int buffer)
   {
        this.gl11.glBindBuffer(target, buffer);
   }
   virtual void glBufferData(int target, int size, Buffer data, int usage)
   {
        this.gl11.glBufferData(target, size, data, usage);
   }
   virtual void glBufferSubData(int target, int offset, int size, Buffer data)
   {
        this.gl11.glBufferSubData(target, offset, size, data);
   }
   virtual void glClipPlanef_3(int plane, float * equation, int offset)
   {
        this.gl11.glClipPlanef(plane, (void *)(equation), offset);
   }
   virtual void glClipPlanef_2(int plane, FloatBuffer equation)
   {
        this.gl11.glClipPlanef(plane, equation);
   }
   virtual void glColor4ub(char red, char green, char blue, char alpha)
   {
        this.gl11.glColor4ub(red, green, blue, alpha);
   }
   virtual void glColorPointer(int size, int type, int stride, int offset)
   {
        this.gl11.glColorPointer(size, type, stride, offset);
   }
   virtual void glDeleteBuffers_3(int n, int * buffers, int offset)
   {
        this.gl11.glDeleteBuffers(n, (void *)(buffers), offset);
   }
   virtual void glDeleteBuffers_2(int n, IntBuffer buffers)
   {
        this.gl11.glDeleteBuffers(n, buffers);
   }
   virtual void glDrawElements(int mode, int count, int type, int offset)
   {
        this.gl11.glDrawElements(mode, count, type, offset);
   }
   virtual void glGenBuffers_3(int n, int * buffers, int offset)
   {
        this.gl11.glGenBuffers(n, (void *)(buffers), offset);
   }
   virtual void glGenBuffers_2(int n, IntBuffer buffers)
   {
        this.gl11.glGenBuffers(n, buffers);
   }
   virtual void glGetBufferParameteriv_4(int target, int pname, int * params, int offset)
   {
        this.gl11.glGetBufferParameteriv(target, pname, (void *)(params), offset);
   }
   virtual void glGetBufferParameteriv_3(int target, int pname, IntBuffer params)
   {
        this.gl11.glGetBufferParameteriv(target, pname, params);
   }
   virtual void glGetClipPlanef_3(int pname, float * eqn, int offset)
   {
        this.gl11.glGetClipPlanef(pname, (void *)(eqn), offset);
   }
   virtual void glGetClipPlanef_2(int pname, FloatBuffer eqn)
   {
        this.gl11.glGetClipPlanef(pname, eqn);
   }
   virtual void glGetFloatv_3(int pname, float * params, int offset)
   {
        this.gl11.glGetFloatv(pname, (void *)(params), offset);
   }
   virtual void glGetFloatv_2(int pname, FloatBuffer params)
   {
        this.gl11.glGetFloatv(pname, params);
   }
   virtual void glGetLightfv_4(int light, int pname, float * params, int offset)
   {
        this.gl11.glGetLightfv(light, pname, (void *)(params), offset);
   }
   virtual void glGetLightfv_3(int light, int pname, FloatBuffer params)
   {
        this.gl11.glGetLightfv(light, pname, params);
   }
   virtual void glGetMaterialfv_4(int face, int pname, float * params, int offset)
   {
        this.gl11.glGetMaterialfv(face, pname, (void *)(params), offset);
   }
   virtual void glGetMaterialfv_3(int face, int pname, FloatBuffer params)
   {
        this.gl11.glGetMaterialfv(face, pname, params);
   }
   virtual void glGetTexEnviv_4(int env, int pname, int * params, int offset)
   {
        this.gl11.glGetTexEnviv(env, pname, (void *)(params), offset);
   }
   virtual void glGetTexEnviv_3(int env, int pname, IntBuffer params)
   {
        this.gl11.glGetTexEnviv(env, pname, params);
   }
   virtual void glGetTexParameterfv_4(int target, int pname, float * params, int offset)
   {
        this.gl11.glGetTexParameterfv(target, pname, (void *)(params), offset);
   }
   virtual void glGetTexParameterfv_3(int target, int pname, FloatBuffer params)
   {
        this.gl11.glGetTexParameterfv(target, pname, params);
   }
   virtual void glGetTexParameteriv_4(int target, int pname, int * params, int offset)
   {
        this.gl11.glGetTexParameteriv(target, pname, (void *)(params), offset);
   }
   virtual void glGetTexParameteriv_3(int target, int pname, IntBuffer params)
   {
        this.gl11.glGetTexParameteriv(target, pname, params);
   }
   virtual bool glIsBuffer(int buffer)
   {
        return this.gl11.glIsBuffer(buffer);
   }
   virtual bool glIsEnabled(int cap)
   {
        return this.gl11.glIsEnabled(cap);
   }
   virtual bool glIsTexture(int texture)
   {
        return this.gl11.glIsTexture(texture);
   }
   virtual void glNormalPointer(int type, int stride, int offset)
   {
        this.gl11.glNormalPointer(type, stride, offset);
   }
   virtual void glPointParameterf(int pname, float param)
   {
        this.gl11.glPointParameterf(pname, param);
   }
   virtual void glPointParameterfv_3(int pname, float * params, int offset)
   {
        this.gl11.glPointParameterfv(pname, (void *)(params), offset);
   }
   virtual void glPointParameterfv_2(int pname, FloatBuffer params)
   {
        this.gl11.glPointParameterfv(pname, params);
   }
   virtual void glTexCoordPointer(int size, int type, int stride, int offset)
   {
        this.gl11.glTexCoordPointer(size, type, stride, offset);
   }
   virtual void glTexEnvi(int target, int pname, int param)
   {
        this.gl11.glTexEnvi(target, pname, param);
   }
   virtual void glTexEnviv_4(int target, int pname, int * params, int offset)
   {
        this.gl11.glTexEnviv(target, pname, (void *)(params), offset);
   }
   virtual void glTexEnviv_3(int target, int pname, IntBuffer params)
   {
        this.gl11.glTexEnviv(target, pname, params);
   }
   virtual void glTexParameterfv_4(int target, int pname, float * params, int offset)
   {
        this.gl11.glTexParameterfv(target, pname, (void *)(params), offset);
   }
   virtual void glTexParameterfv_3(int target, int pname, FloatBuffer params)
   {
        this.gl11.glTexParameterfv(target, pname, params);
   }
   virtual void glTexParameteri(int target, int pname, int param)
   {
        this.gl11.glTexParameteri(target, pname, param);
   }
   virtual void glTexParameteriv_4(int target, int pname, int * params, int offset)
   {
        this.gl11.glTexParameteriv(target, pname, (void *)(params), offset);
   }
   virtual void glTexParameteriv_3(int target, int pname, IntBuffer params)
   {
        this.gl11.glTexParameteriv(target, pname, params);
   }
   virtual void glTexParameterxv(int target, int pname, int * params, int offset)
   {
        this.gl11.glTexParameteriv(target, pname, (void *)(params), offset);
   }
   virtual void glVertexPointer(int size, int type, int stride, int offset)
   {
        this.gl11.glVertexPointer(size, type, stride, offset);
   }
};


void JOGL11_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


