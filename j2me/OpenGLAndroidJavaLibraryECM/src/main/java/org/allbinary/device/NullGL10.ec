/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2025 AllBinary 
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
// package org.allbinary.device
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "GL10"
import "Buffer"
import "IntBuffer"
import "FloatBuffer"
import "StringUtil"

public class NullGL10 : JObject
{
public:

   bool jimplements(const char * jname)
   {
      return !strcmp(jname, "GL10") || !strcmp(jname, "GL") || JObject::jimplements(jname);
   }

   NullGL10 jinit_NullGL10_0()
   {
      jinit_JObject_0();
      return this;
   }
   virtual void glActiveTexture(int texture)
   {
        return;
   }
   virtual void glAlphaFunc(int func, float ref)
   {
        return;
   }
   virtual void glAlphaFuncx(int func, int ref)
   {
   }
   virtual void glBindTexture(int target, int texture)
   {
        return;
   }
   virtual void glBlendFunc(int sfactor, int dfactor)
   {
        return;
   }
   virtual void glClear(int mask)
   {
        return;
   }
   virtual void glClearColor(float red, float green, float blue, float alpha)
   {
        return;
   }
   virtual void glClearColorx(int red, int green, int blue, int alpha)
   {
   }
   virtual void glClearDepthf(float depth)
   {
        return;
   }
   virtual void glClearDepthx(int depth)
   {
   }
   virtual void glClearStencil(int s)
   {
        return;
   }
   virtual void glClientActiveTexture(int texture)
   {
        return;
   }
   virtual void glColor4f(float red, float green, float blue, float alpha)
   {
        return;
   }
   virtual void glColor4x(int red, int green, int blue, int alpha)
   {
   }
   virtual void glColorMask(bool red, bool green, bool blue, bool alpha)
   {
        return;
   }
   virtual void glColorPointer(int size, int type, int stride, Buffer pointer)
   {
        return;
   }
   virtual void glCompressedTexImage2D(int target, int level, int internalformat, int width, int height, int border, int imageSize, Buffer data)
   {
        return;
   }
   virtual void glCompressedTexSubImage2D(int target, int level, int xoffset, int yoffset, int width, int height, int format, int imageSize, Buffer data)
   {
        return;
   }
   virtual void glCopyTexImage2D(int target, int level, int internalformat, int x, int y, int width, int height, int border)
   {
        return;
   }
   virtual void glCopyTexSubImage2D(int target, int level, int xoffset, int yoffset, int x, int y, int width, int height)
   {
        return;
   }
   virtual void glCullFace(int mode)
   {
        return;
   }
   virtual void glDeleteTextures_3(int n, int * textures, int offset)
   {
        return;
   }
   virtual void glDeleteTextures_2(int n, IntBuffer textures)
   {
        return;
   }
   virtual void glDepthFunc(int func)
   {
        return;
   }
   virtual void glDepthMask(bool flag)
   {
        return;
   }
   virtual void glDepthRangef(float zNear, float zFar)
   {
        return;
   }
   virtual void glDepthRangex(int zNear, int zFar)
   {
   }
   virtual void glDisable(int cap)
   {
        return;
   }
   virtual void glDisableClientState(int array)
   {
        return;
   }
   virtual void glDrawArrays(int mode, int first, int count)
   {
        return;
   }
   virtual void glDrawElements(int mode, int count, int type, Buffer indices)
   {
        return;
   }
   virtual void glEnable(int cap)
   {
        return;
   }
   virtual void glEnableClientState(int array)
   {
        return;
   }
   virtual void glFinish()
   {
        return;
   }
   virtual void glFlush()
   {
        return;
   }
   virtual void glFogf(int pname, float param)
   {
        return;
   }
   virtual void glFogfv_3(int pname, float * params, int offset)
   {
        return;
   }
   virtual void glFogfv_2(int pname, FloatBuffer params)
   {
        return;
   }
   virtual void glFogx(int pname, int param)
   {
   }
   virtual void glFogxv_3(int pname, int * params, int offset)
   {
   }
   virtual void glFogxv_2(int pname, IntBuffer params)
   {
   }
   virtual void glFrontFace(int mode)
   {
        return;
   }
   virtual void glFrustumf(float left, float right, float bottom, float top, float zNear, float zFar)
   {
        return;
   }
   virtual void glFrustumx(int left, int right, int bottom, int top, int zNear, int zFar)
   {
   }
   virtual void glGenTextures_3(int n, int * textures, int offset)
   {
        return;
   }
   virtual void glGenTextures_2(int n, IntBuffer textures)
   {
        return;
   }
   virtual int glGetError()
   {
        return 0;
   }
   virtual void glGetIntegerv_3(int pname, int * params, int offset)
   {
        return;
   }
   virtual void glGetIntegerv_2(int pname, IntBuffer params)
   {
        return;
   }
   virtual JString glGetString(int name)
   {
      StringUtil jtemp1;
        jtemp1 = StringUtil_getInstance();
        return jtemp1.EMPTY_STRING;
   }
   virtual void glHint(int target, int mode)
   {
        return;
   }
   virtual void glLightModelf(int pname, float param)
   {
        return;
   }
   virtual void glLightModelfv_3(int pname, float * params, int offset)
   {
        return;
   }
   virtual void glLightModelfv_2(int pname, FloatBuffer params)
   {
        return;
   }
   virtual void glLightModelx(int pname, int param)
   {
   }
   virtual void glLightModelxv_3(int pname, int * params, int offset)
   {
   }
   virtual void glLightModelxv_2(int pname, IntBuffer params)
   {
   }
   virtual void glLightf(int light, int pname, float param)
   {
        return;
   }
   virtual void glLightfv_4(int light, int pname, float * params, int offset)
   {
        return;
   }
   virtual void glLightfv_3(int light, int pname, FloatBuffer params)
   {
        return;
   }
   virtual void glLightx(int light, int pname, int param)
   {
   }
   virtual void glLightxv_4(int light, int pname, int * params, int offset)
   {
   }
   virtual void glLightxv_3(int light, int pname, IntBuffer params)
   {
   }
   virtual void glLineWidth(float width)
   {
        return;
   }
   virtual void glLineWidthx(int width)
   {
   }
   virtual void glLoadIdentity()
   {
        return;
   }
   virtual void glLoadMatrixf_2(float * m, int offset)
   {
        return;
   }
   virtual void glLoadMatrixf_1(FloatBuffer m)
   {
        return;
   }
   virtual void glLoadMatrixx_2(int * m, int offset)
   {
   }
   virtual void glLoadMatrixx_1(IntBuffer m)
   {
   }
   virtual void glLogicOp(int opcode)
   {
        return;
   }
   virtual void glMaterialf(int face, int pname, float param)
   {
        return;
   }
   virtual void glMaterialfv_4(int face, int pname, float * params, int offset)
   {
        return;
   }
   virtual void glMaterialfv_3(int face, int pname, FloatBuffer params)
   {
        return;
   }
   virtual void glMaterialx(int face, int pname, int param)
   {
   }
   virtual void glMaterialxv_4(int face, int pname, int * params, int offset)
   {
   }
   virtual void glMaterialxv_3(int face, int pname, IntBuffer params)
   {
   }
   virtual void glMatrixMode(int mode)
   {
        return;
   }
   virtual void glMultMatrixf_2(float * m, int offset)
   {
        return;
   }
   virtual void glMultMatrixf_1(FloatBuffer m)
   {
        return;
   }
   virtual void glMultMatrixx_2(int * m, int offset)
   {
   }
   virtual void glMultMatrixx_1(IntBuffer m)
   {
   }
   virtual void glMultiTexCoord4f(int target, float s, float t, float r, float q)
   {
        return;
   }
   virtual void glMultiTexCoord4x(int target, int s, int t, int r, int q)
   {
   }
   virtual void glNormal3f(float nx, float ny, float nz)
   {
        return;
   }
   virtual void glNormal3x(int nx, int ny, int nz)
   {
   }
   virtual void glNormalPointer(int type, int stride, Buffer pointer)
   {
        return;
   }
   virtual void glOrthof(float left, float right, float bottom, float top, float zNear, float zFar)
   {
        return;
   }
   virtual void glOrthox(int left, int right, int bottom, int top, int zNear, int zFar)
   {
   }
   virtual void glPixelStorei(int pname, int param)
   {
        return;
   }
   virtual void glPointSize(float size)
   {
        return;
   }
   virtual void glPointSizex(int size)
   {
   }
   virtual void glPolygonOffset(float factor, float units)
   {
        return;
   }
   virtual void glPolygonOffsetx(int factor, int units)
   {
   }
   virtual void glPopMatrix()
   {
        return;
   }
   virtual void glPushMatrix()
   {
        return;
   }
   virtual void glReadPixels(int x, int y, int width, int height, int format, int type, Buffer pixels)
   {
        return;
   }
   virtual void glRotatef(float angle, float x, float y, float z)
   {
        return;
   }
   virtual void glRotatex(int angle, int x, int y, int z)
   {
        return;
   }
   virtual void glSampleCoverage(float value, bool invert)
   {
        return;
   }
   virtual void glSampleCoveragex(int value, bool invert)
   {
   }
   virtual void glScalef(float x, float y, float z)
   {
        return;
   }
   virtual void glScalex(int x, int y, int z)
   {
        return;
   }
   virtual void glScissor(int x, int y, int width, int height)
   {
        return;
   }
   virtual void glShadeModel(int mode)
   {
        return;
   }
   virtual void glStencilFunc(int func, int ref, int mask)
   {
        return;
   }
   virtual void glStencilMask(int mask)
   {
        return;
   }
   virtual void glStencilOp(int fail, int zfail, int zpass)
   {
        return;
   }
   virtual void glTexCoordPointer(int size, int type, int stride, Buffer pointer)
   {
        return;
   }
   virtual void glTexEnvf(int target, int pname, float param)
   {
        return;
   }
   virtual void glTexEnvfv_4(int target, int pname, float * params, int offset)
   {
        return;
   }
   virtual void glTexEnvfv_3(int target, int pname, FloatBuffer params)
   {
        return;
   }
   virtual void glTexEnvx(int target, int pname, int param)
   {
   }
   virtual void glTexEnvxv_4(int target, int pname, int * params, int offset)
   {
   }
   virtual void glTexEnvxv_3(int target, int pname, IntBuffer params)
   {
   }
   virtual void glTexImage2D(int target, int level, int internalformat, int width, int height, int border, int format, int type, Buffer pixels)
   {
        return;
   }
   virtual void glTexParameterf(int target, int pname, float param)
   {
        return;
   }
   virtual void glTexParameterx(int target, int pname, int param)
   {
   }
   virtual void glTexSubImage2D(int target, int level, int xoffset, int yoffset, int width, int height, int format, int type, Buffer pixels)
   {
        return;
   }
   virtual void glTranslatef(float x, float y, float z)
   {
        return;
   }
   virtual void glTranslatex(int x, int y, int z)
   {
   }
   virtual void glVertexPointer(int size, int type, int stride, Buffer pointer)
   {
        return;
   }
   virtual void glViewport(int x, int y, int width, int height)
   {
        return;
   }
};

NullGL10 NullGL10_NULL_GL10;

void NullGL10_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   NullGL10_NULL_GL10 = (NullGL10 { }).jinit_NullGL10_0();
}


