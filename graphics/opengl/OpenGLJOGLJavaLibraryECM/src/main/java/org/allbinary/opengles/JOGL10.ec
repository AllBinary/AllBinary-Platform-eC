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
import "GL10"
import "GL2"
import "GLU"
import "GL"
import "Buffer"
import "IntBuffer"
import "FloatBuffer"

//JOGLEToKhronosGL10
public class JOGL10 : JObject
{
public:
   JString RED;
   JString GREEN;
   JString BLUE;
   JString ALPHA;
   JString PNAME;
   JString _PNAME_;
   JString PARAM;
   JString PARAMS;
   JString LIGHT;
   JString FACE;
   JString TARGET;
   GL2 gl10;
   GLU glu;
   int GL_LINE;
   int GL_QUAD_STRIP;

   bool jimplements(const char * jname)
   {
      return !strcmp(jname, "GL10") || !strcmp(jname, "GL") || JObject::jimplements(jname);
   }

   void jfields_JOGL10()
   {
    this.RED = JR_lit("red: ");
    this.GREEN = JR_lit(" green: ");
    this.BLUE = JR_lit(" blue: ");
    this.ALPHA = JR_lit(" alpha: ");
    this.PNAME = JR_lit("pname: ");
    this._PNAME_ = JR_lit(" pname: ");
    this.PARAM = JR_lit(" param: ");
    this.PARAMS = JR_lit(" params: ");
    this.LIGHT = JR_lit("light: ");
    this.FACE = JR_lit("face: ");
    this.TARGET = JR_lit("target: ");
   }
   JOGL10 jinit_JOGL10_2(JObject gl, GL2 gl2)
   {
      jinit_JObject_0();
      jfields_JOGL10();
      {
        this.gl10 = gl2;
        this.glu = GLU_createGLU(this.gl10);
        this.GL_LINE = GL2_GL_LINE;
        this.GL_QUAD_STRIP = GL2_GL_QUAD_STRIP;
      }
      return this;
   }
   virtual GL2 getJOGLGL()
   {
        return this.gl10;
   }
   virtual void glActiveTexture(int texture)
   {
        this.gl10.glActiveTexture(texture);
   }
   virtual void glAlphaFunc(int func, float ref)
   {
        this.gl10.glAlphaFunc(func, ref);
   }
   virtual void glBindTexture(int target, int texture)
   {
        this.gl10.glBindTexture(target, texture);
   }
   virtual void glBlendFunc(int sfactor, int dfactor)
   {
        this.gl10.glBlendFunc(sfactor, dfactor);
   }
   virtual void glClear(int mask)
   {
        this.gl10.glClear(mask);
   }
   virtual void glClearColor(float red, float green, float blue, float alpha)
   {
        this.gl10.glClearColor(red, green, blue, alpha);
   }
   virtual void glClearDepthf(float depth)
   {
        this.gl10.glClearDepthf(depth);
   }
   virtual void glClearStencil(int s)
   {
        this.gl10.glClearStencil(s);
   }
   virtual void glClientActiveTexture(int texture)
   {
        this.gl10.glClientActiveTexture(texture);
   }
   virtual void glColor4f(float red, float green, float blue, float alpha)
   {
        this.gl10.glColor4f(red, green, blue, alpha);
   }
   virtual void glColorMask(bool red, bool green, bool blue, bool alpha)
   {
        this.gl10.glColorMask(red, green, blue, alpha);
   }
   virtual void glColorPointer(int size, int type, int stride, Buffer pointer)
   {
        this.gl10.glColorPointer(size, type, stride, pointer);
   }
   virtual void glCompressedTexImage2D(int target, int level, int internalformat, int width, int height, int border, int imageSize, Buffer data)
   {
        this.gl10.glCompressedTexImage2D(target, level, internalformat, width, height, border, imageSize, data);
   }
   virtual void glCompressedTexSubImage2D(int target, int level, int xoffset, int yoffset, int width, int height, int format, int imageSize, Buffer data)
   {
        this.gl10.glCompressedTexSubImage2D(target, level, xoffset, yoffset, width, height, format, imageSize, data);
   }
   virtual void glCopyTexImage2D(int target, int level, int internalformat, int x, int y, int width, int height, int border)
   {
        this.gl10.glCopyTexImage2D(target, level, internalformat, x, y, width, height, border);
   }
   virtual void glCopyTexSubImage2D(int target, int level, int xoffset, int yoffset, int x, int y, int width, int height)
   {
        this.gl10.glCopyTexSubImage2D(target, level, xoffset, yoffset, x, y, width, height);
   }
   virtual void glCullFace(int mode)
   {
        this.gl10.glCullFace(mode);
   }
   virtual void glDeleteTextures_3(int n, int * textures, int offset)
   {
        this.gl10.glDeleteTextures(n, (void *)(textures), offset);
   }
   virtual void glDeleteTextures_2(int n, IntBuffer textures)
   {
        this.gl10.glDeleteTextures(n, textures);
   }
   virtual void glDepthFunc(int func)
   {
        this.gl10.glDepthFunc(func);
   }
   virtual void glDepthMask(bool flag)
   {
        this.gl10.glDepthMask(flag);
   }
   virtual void glDepthRangef(float zNear, float zFar)
   {
        this.gl10.glDepthRangef(zNear, zFar);
   }
   virtual void glDisable(int cap)
   {
        this.gl10.glDisable(cap);
   }
   virtual void glDisableClientState(int array)
   {
        this.gl10.glDisableClientState(array);
   }
   virtual void glDrawArrays(int mode, int first, int count)
   {
        this.gl10.glDrawArrays(mode, first, count);
   }
   virtual void glDrawElements(int mode, int count, int type, Buffer indices)
   {
        this.gl10.glDrawElements(mode, count, type, indices);
   }
   virtual void glEnable(int cap)
   {
        this.gl10.glEnable(cap);
   }
   virtual void glEnableClientState(int array)
   {
        this.gl10.glEnableClientState(array);
   }
   virtual void glFinish()
   {
        this.gl10.glFinish();
   }
   virtual void glFlush()
   {
        this.gl10.glFlush();
   }
   virtual void glFogf(int pname, float param)
   {
        this.gl10.glFogf(pname, param);
   }
   virtual void glFogfv_3(int pname, float * params, int offset)
   {
        this.gl10.glFogfv(pname, (void *)(params), offset);
   }
   virtual void glFogfv_2(int pname, FloatBuffer params)
   {
        this.gl10.glFogfv(pname, params);
   }
   virtual void glFrontFace(int mode)
   {
        this.gl10.glFrontFace(mode);
   }
   virtual void glFrustumf(float left, float right, float bottom, float top, float zNear, float zFar)
   {
        this.gl10.glFrustumf(left, right, bottom, top, zNear, zFar);
   }
   virtual void glGenTextures_3(int n, int * textures, int offset)
   {
        this.gl10.glGenTextures(n, (void *)(textures), offset);
   }
   virtual void glGenTextures_2(int n, IntBuffer textures)
   {
        this.gl10.glGenTextures(n, textures);
   }
   virtual int glGetError()
   {
        return this.gl10.glGetError();
   }
   virtual void glGetIntegerv_3(int pname, int * params, int offset)
   {
        this.gl10.glGetIntegerv(pname, (void *)(params), offset);
   }
   virtual void glGetIntegerv_2(int pname, IntBuffer params)
   {
        this.gl10.glGetIntegerv(pname, params);
   }
   virtual JString glGetString(int name)
   {
        return this.gl10.glGetString(name);
   }
   virtual void glHint(int target, int mode)
   {
        this.gl10.glHint(target, mode);
   }
   virtual void glLightModelf(int pname, float param)
   {
        this.gl10.glLightModelf(pname, param);
   }
   virtual void glLightModelfv_3(int pname, float * params, int offset)
   {
        this.gl10.glLightModelfv(pname, (void *)(params), offset);
   }
   virtual void glLightModelfv_2(int pname, FloatBuffer params)
   {
        this.gl10.glLightModelfv(pname, params);
   }
   virtual void glLightf(int light, int pname, float param)
   {
        this.gl10.glLightf(light, pname, param);
   }
   virtual void glLightfv_4(int light, int pname, float * params, int offset)
   {
        this.gl10.glLightfv(light, pname, (void *)(params), offset);
   }
   virtual void glLightfv_3(int light, int pname, FloatBuffer params)
   {
        this.gl10.glLightfv(light, pname, params);
   }
   virtual void glLineWidth(float width)
   {
        this.gl10.glLineWidth(width);
   }
   virtual void glLoadIdentity()
   {
        this.gl10.glLoadIdentity();
   }
   virtual void glLoadMatrixf_2(float * m, int offset)
   {
        this.gl10.glLoadMatrixf((void *)(m), offset);
   }
   virtual void glLoadMatrixf_1(FloatBuffer m)
   {
        this.gl10.glLoadMatrixf(m);
   }
   virtual void glLogicOp(int opcode)
   {
        this.gl10.glLogicOp(opcode);
   }
   virtual void glMaterialf(int face, int pname, float param)
   {
        this.gl10.glMaterialf(face, pname, param);
   }
   virtual void glMaterialfv_4(int face, int pname, float * params, int offset)
   {
        this.gl10.glMaterialfv(face, pname, (void *)(params), offset);
   }
   virtual void glMaterialfv_3(int face, int pname, FloatBuffer params)
   {
        this.gl10.glMaterialfv(face, pname, params);
   }
   virtual void glMatrixMode(int mode)
   {
        this.gl10.glMatrixMode(mode);
   }
   virtual void glMultMatrixf_2(float * m, int offset)
   {
        this.gl10.glMultMatrixf((void *)(m), offset);
   }
   virtual void glMultMatrixf_1(FloatBuffer m)
   {
        this.gl10.glMultMatrixf(m);
   }
   virtual void glMultiTexCoord4f(int target, float s, float t, float r, float q)
   {
        this.gl10.glMultiTexCoord4f(target, s, t, r, q);
   }
   virtual void glNormal3f(float nx, float ny, float nz)
   {
        this.gl10.glNormal3f(nx, ny, nz);
   }
   virtual void glNormalPointer(int type, int stride, Buffer pointer)
   {
        this.gl10.glNormalPointer(type, stride, pointer);
   }
   virtual void glOrthof(float left, float right, float bottom, float top, float zNear, float zFar)
   {
        this.gl10.glOrthof(left, right, bottom, top, zNear, zFar);
   }
   virtual void glPixelStorei(int pname, int param)
   {
        this.gl10.glPixelStorei(pname, param);
   }
   virtual void glPointSize(float size)
   {
        this.gl10.glPointSize(size);
   }
   virtual void glPolygonOffset(float factor, float units)
   {
        this.gl10.glPolygonOffset(factor, units);
   }
   virtual void glPopMatrix()
   {
        this.gl10.glPopMatrix();
   }
   virtual void glPushMatrix()
   {
        this.gl10.glPushMatrix();
   }
   virtual void glReadPixels(int x, int y, int width, int height, int format, int type, Buffer pixels)
   {
        this.gl10.glReadPixels(x, y, width, height, format, type, pixels);
   }
   virtual void glRotatef(float angle, float x, float y, float z)
   {
        this.gl10.glRotatef(angle, x, y, z);
   }
   virtual void glRotatex(int angle, int x, int y, int z)
   {
        this.gl10.glRotatef(angle, x, y, z);
   }
   virtual void glSampleCoverage(float value, bool invert)
   {
        this.gl10.glSampleCoverage(value, invert);
   }
   virtual void glScalef(float x, float y, float z)
   {
        this.gl10.glScalef(x, y, z);
   }
   virtual void glScalex(int x, int y, int z)
   {
        this.gl10.glScalef(x, y, z);
   }
   virtual void glScissor(int x, int y, int width, int height)
   {
        this.gl10.glScissor(x, y, width, height);
   }
   virtual void glShadeModel(int mode)
   {
        this.gl10.glShadeModel(mode);
   }
   virtual void glStencilFunc(int func, int ref, int mask)
   {
        this.gl10.glStencilFunc(func, ref, mask);
   }
   virtual void glStencilMask(int mask)
   {
        this.gl10.glStencilMask(mask);
   }
   virtual void glStencilOp(int fail, int zfail, int zpass)
   {
        this.gl10.glStencilOp(fail, zfail, zpass);
   }
   virtual void glTexCoordPointer(int size, int type, int stride, Buffer pointer)
   {
        this.gl10.glTexCoordPointer(size, type, stride, pointer);
   }
   virtual void glTexEnvf(int target, int pname, float param)
   {
        this.gl10.glTexEnvf(target, pname, param);
   }
   virtual void glTexEnvfv_4(int target, int pname, float * params, int offset)
   {
        this.gl10.glTexEnvfv(target, pname, (void *)(params), offset);
   }
   virtual void glTexEnvfv_3(int target, int pname, FloatBuffer params)
   {
        this.gl10.glTexEnvfv(target, pname, params);
   }
   virtual void glTexImage2D(int target, int level, int internalformat, int width, int height, int border, int format, int type, Buffer pixels)
   {
        this.gl10.glTexImage2D(target, level, internalformat, width, height, border, format, type, pixels);
   }
   virtual void glTexParameterf(int target, int pname, float param)
   {
        this.gl10.glTexParameterf(target, pname, param);
   }
   virtual void glTexParameteri(int target, int pname, int param)
   {
        this.gl10.glTexParameteri(target, pname, param);
   }
   virtual void glTexSubImage2D(int target, int level, int xoffset, int yoffset, int width, int height, int format, int type, Buffer pixels)
   {
        this.gl10.glTexSubImage2D(target, level, xoffset, yoffset, width, height, format, type, pixels);
   }
   virtual void glTranslatef(float x, float y, float z)
   {
        this.gl10.glTranslatef(x, y, z);
   }
   virtual void glVertexPointer(int size, int type, int stride, Buffer pointer)
   {
        this.gl10.glVertexPointer(size, type, stride, pointer);
   }
   virtual void glViewport(int x, int y, int width, int height)
   {
        this.gl10.glViewport(x, y, width, height);
   }
   virtual void glBegin(int i)
   {
        this.gl10.glBegin(i);
   }
   virtual void glEnd()
   {
        this.gl10.glEnd();
   }
   virtual void glVertex3f(float f, float f2, float f3)
   {
        this.gl10.glVertex3f(f, f2, f3);
   }
   virtual void glPolygonMode(int i, int i1)
   {
        this.gl10.glPolygonMode(i, i1);
   }
};


void JOGL10_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


