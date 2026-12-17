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
import "LogUtil"
import "StringUtil"
import "Features"
import "OpenGLFeatureFactory"
import "OpenGLImageSpecificFactory"
import "StringMaker"
import "GL10"
import "CommonSeps"
import "CommonStrings"
import "GL11"
import "PreLogUtil"
import "AndroidUtil"
import "OpenGLESGL10ImageFactory"
import "OpenGLESGL11VBOImageFactory"
import "OpenGLFeature"
import "Tokenizer"
import "BasicArrayListD"
import "BasicArrayList"

public class OpenGLCapabilities : JObject
{
public:
   LogUtil logUtil;
   bool CUSTOM_GL_SURFACE_VIEW;
   StringUtil stringUtil;
   bool initialized;
   JString glVersionString;
   JString glShaderVersionString;
   int shaderVersion;
   JString glRenderer;
   JString glVendor;
   JString glExtensions;
   bool possiblyAccelerated;
   JString acceleratedString;
   int maxTextureSize;
   JString VERSION_1_0;
   JString VERSION_1_1;
   JString VERSION_2_0;
   JString VERSION_3_0;
   JString VERSION_3_1;
   JString VERSION_3_2;
   JString VERSION_HIGHER_THAN_EXISTS;
   JString VERSION_UNK;
   JString GL_EXT_GPU_SHADER_100;
   JString GL_EXT_GPU_SHADER4;
   JString glVersion;
   JString glInstanceVersion;
   bool glExtensionDrawTexture;
   bool glThreedDrawTexture;
   bool glExtensionGPUShader4;
   bool glExtensionGPUShader100;
   bool vertexBufferObjectSupport;

   void jfields_OpenGLCapabilities()
   {
    this.logUtil = LogUtil_getInstance();
    this.CUSTOM_GL_SURFACE_VIEW = true;
    this.stringUtil = StringUtil_getInstance();
    this.initialized = false;
    this.glVersionString = this.stringUtil.EMPTY_STRING;
    this.glShaderVersionString = this.stringUtil.EMPTY_STRING;
    this.shaderVersion = 0;
    this.glRenderer = this.stringUtil.EMPTY_STRING;
    this.glVendor = this.stringUtil.EMPTY_STRING;
    this.glExtensions = this.stringUtil.EMPTY_STRING;
    this.acceleratedString = this.stringUtil.EMPTY_STRING;
    this.maxTextureSize = 64;
    this.VERSION_1_0 = JR_lit("1.0");
    this.VERSION_1_1 = JR_lit("1.1");
    this.VERSION_2_0 = JR_lit("2.0");
    this.VERSION_3_0 = JR_lit("3.0");
    this.VERSION_3_1 = JR_lit("3.1");
    this.VERSION_3_2 = JR_lit("3.2");
    this.VERSION_HIGHER_THAN_EXISTS = JR_lit("999.999");
    this.VERSION_UNK = JR_lit("Unk");
    this.GL_EXT_GPU_SHADER_100 = JR_lit("GL_ARB_shading_language_100");
    this.GL_EXT_GPU_SHADER4 = JR_lit("GL_EXT_gpu_shader4");
    this.glVersion = this.glVersionString;
    this.glInstanceVersion = this.VERSION_UNK;
   }
   OpenGLCapabilities jinit_OpenGLCapabilities_0()
   {
      jinit_JObject_0();
      jfields_OpenGLCapabilities();
      {
      }
      return this;
   }
   virtual bool isInitialized()
   {
        return this.initialized;
   }
   void requireInitialization()
   {
   }
   virtual void initCapabilities(JObject gl)
   {
      CommonSeps jtemp1;
      StringUtil jtemp2;
      JString jtemp3;
      StringMaker jtemp4;
      StringMaker jtemp5;
      StringMaker jtemp6;
      StringMaker jtemp7;
      StringMaker jtemp8;
        JString METHOD_NAME;
        METHOD_NAME = JR_lit("initGLCapabilities");
        {
            JR_Frame jtry1;
            Throwable jrethrow1 = null;
            JR_push(&jtry1);
            if (setjmp(jtry1.buf) == 0) {
            Features features;
            OpenGLFeatureFactory openGLFeatureFactory;
            OpenGLImageSpecificFactory openGLImageSpecificFactory;
            StringMaker stringBuffer;
            int GL_SHADING_LANGUAGE_VERSION;
            StringUtil stringUtil;
            int * maxTextureSizeArray;
            features = Features_getInstance();
            openGLFeatureFactory = OpenGLFeatureFactory_getInstance();
            openGLImageSpecificFactory = OpenGLImageSpecificFactory_getInstance();
            stringBuffer = (StringMaker { }).jinit_StringMaker_0();
            this.glVersionString = ((JString)((void * (*)(void *, int))JR_method(gl, "glGetString"))(gl, (GL10_jclinit(), GL10_GL_VERSION)));
            GL_SHADING_LANGUAGE_VERSION = 0x8b8c;
            this.glShaderVersionString = ((JString)((void * (*)(void *, int))JR_method(gl, "glGetString"))(gl, GL_SHADING_LANGUAGE_VERSION));
            if (this.glShaderVersionString == null) {
                this.glShaderVersionString = this.stringUtil.EMPTY_STRING;
            }
            {
                JR_Frame jtry2;
                Throwable jrethrow2 = null;
                JR_push(&jtry2);
                if (setjmp(jtry2.buf) == 0) {
                if (this.glShaderVersionString != null && this.glShaderVersionString.indexOfChar_1(((uint16) '.')) >= 0) {
                    int startIndex;
                    startIndex = this.glShaderVersionString.lastIndexOfChar_1(((uint16) ' '));
                    if (startIndex >= 0) {
                        this.glShaderVersionString = this.glShaderVersionString.substring_1(startIndex + 1);
                    }
                    jtemp1 = CommonSeps_getInstance();
                    jtemp2 = StringUtil_getInstance();
                    this.shaderVersion = Integer_parseInt(this.glShaderVersionString.replace(jtemp1.PERIOD, jtemp2.EMPTY_STRING));
                }
                JR_pop(&jtry2);
                } else {
                Throwable jcaught2 = jtry2.exception;
                if (JR_isA(jcaught2, class(Exception))) {
                Exception e = (Exception)jcaught2;
                CommonStrings commonStrings;
                commonStrings = CommonStrings_getInstance();
                this.logUtil.put(commonStrings.EXCEPTION, this, METHOD_NAME, e);
                }
                else jrethrow2 = jcaught2;
                }
                if (jrethrow2 != null) JR_throw(jrethrow2);
            }
            this.glRenderer = ((JString)((void * (*)(void *, int))JR_method(gl, "glGetString"))(gl, (GL10_jclinit(), GL10_GL_RENDERER)));
            this.glVendor = ((JString)((void * (*)(void *, int))JR_method(gl, "glGetString"))(gl, (GL10_jclinit(), GL10_GL_VENDOR)));
            this.glExtensions = ((JString)((void * (*)(void *, int))JR_method(gl, "glGetString"))(gl, (GL10_jclinit(), GL10_GL_EXTENSIONS)));
            if (this.glExtensions.indexOf_1(this.GL_EXT_GPU_SHADER_100) >= 0) {
                this.glExtensionGPUShader100 = 1;
            } else {
                this.glExtensionGPUShader100 = 0;
            }
            if (this.glExtensions.indexOf_1(this.GL_EXT_GPU_SHADER4) >= 0) {
                this.glExtensionGPUShader4 = 1;
            } else {
                this.glExtensionGPUShader4 = 0;
            }
            if (this.glRenderer == null) {
                this.glRenderer = this.stringUtil.EMPTY_STRING;
            }
            jtemp3 = this.glRenderer.toLowerCase();
            if (jtemp3.indexOf_1(JR_lit("pixelflinger")) >= 0) {
                this.acceleratedString = JR_concat(JR_ofString(JR_lit("Probably Not for ")), JR_ofString(this.glRenderer));
                this.possiblyAccelerated = 0;
            } else {
                this.acceleratedString = JR_concat(JR_ofString(JR_lit("Probably for ")), JR_ofString(this.glRenderer));
                this.possiblyAccelerated = 1;
            }
            this.glExtensionDrawTexture = 0;
            if (this.glVersionString == null) {
                this.glVersionString = this.stringUtil.EMPTY_STRING;
                this.glVersion = this.VERSION_UNK;
            } else if (this.glVersionString.indexOf_1(JR_lit(" 1.0")) >= 0) {
                this.glVersion = this.VERSION_1_0;
            } else if (this.glVersionString.indexOf_1(JR_lit(" 1.1")) >= 0) {
                this.glVersion = this.VERSION_1_1;
            } else {
                this.glVersion = this.VERSION_UNK;
            }
            if (JR_implements(gl, "GL11")) {
                this.glInstanceVersion = this.VERSION_1_1;
            } else if (JR_implements(gl, "GL10")) {
                this.glInstanceVersion = this.VERSION_1_0;
            }
            if (this.glVendor == null) {
                this.glVendor = this.stringUtil.EMPTY_STRING;
            }
            if (this.glExtensions == null) {
                this.glExtensions = this.stringUtil.EMPTY_STRING;
            }
            if (this.possiblyAccelerated) {
                jtemp8 = (StringMaker { }).jinit_StringMaker_0();
                jtemp7 = jtemp8.append(JR_lit("VBO:?"));
                jtemp6 = jtemp7.appendboolean((this.glInstanceVersion == this.VERSION_1_1));
                jtemp5 = jtemp6.append(JR_lit("||"));
                jtemp4 = jtemp5.appendboolean(this.isExtension(openGLFeatureFactory.OPENGL_VERTEX_BUFFER_OBJECT));
                PreLogUtil_put(jtemp4.toString(), this, METHOD_NAME);
                if ((this.glInstanceVersion == this.VERSION_1_1 || this.isExtension(openGLFeatureFactory.OPENGL_VERTEX_BUFFER_OBJECT))) {
                    if (AndroidUtil_isAndroid()) {
                        PreLogUtil_put(JR_lit("VBO implementation was detected, but disabled by default for Android"), this, METHOD_NAME);
                    } else {
                        PreLogUtil_put(JR_lit("VBO implementation was detected, but disabled for now"), this, METHOD_NAME);
                    }
                }
            }
            stringUtil = StringUtil_getInstance();
            if (features.isDefault(openGLFeatureFactory.OPENGL_AUTO_SELECT)) {
                if (this.vertexBufferObjectSupport) {
                    openGLImageSpecificFactory.setImageFactory((OpenGLESGL11VBOImageFactory { }).jinit_OpenGLESGL11VBOImageFactory_0());
                } else {
                    stringBuffer.append(JR_lit("OpenGL is on but "));
                    stringBuffer.append(stringUtil.toString1(openGLFeatureFactory.OPENGL_DRAW_TEXTURE));
                    stringBuffer.append(JR_lit(" was not available"));
                    PreLogUtil_put(stringBuffer.toString(), this, METHOD_NAME);
                    openGLImageSpecificFactory.setImageFactory((OpenGLESGL10ImageFactory { }).jinit_OpenGLESGL10ImageFactory_0());
                }
            } else {
                stringBuffer.append(stringUtil.toString1(openGLFeatureFactory.OPENGL_AUTO_SELECT));
                stringBuffer.append(JR_lit(" is not on"));
                PreLogUtil_put(stringBuffer.toString(), this, METHOD_NAME);
                openGLImageSpecificFactory.setImageFactory((OpenGLESGL10ImageFactory { }).jinit_OpenGLESGL10ImageFactory_0());
            }
            maxTextureSizeArray = ((int *) JR_newArray(sizeof(int), 1));
            ((void (*)(void *, int, void *, int))JR_method(gl, "glGetIntegerv_3"))(gl, (GL10_jclinit(), GL10_GL_MAX_TEXTURE_SIZE), (void *)(maxTextureSizeArray), 0);
            this.maxTextureSize = maxTextureSizeArray[JR_index((void *)(maxTextureSizeArray), 0)];
            this.initialized = 1;
            JR_pop(&jtry1);
            } else {
            Throwable jcaught1 = jtry1.exception;
            if (JR_isA(jcaught1, class(Exception))) {
            Exception e = (Exception)jcaught1;
            CommonStrings commonStrings;
            commonStrings = CommonStrings_getInstance();
            this.logUtil.put(commonStrings.EXCEPTION, this, METHOD_NAME, e);
            }
            else jrethrow1 = jcaught1;
            }
            if (jrethrow1 != null) JR_throw(jrethrow1);
        }
   }
   bool isExtension(OpenGLFeature gameFeature)
   {
        int index;
        index = this.glExtensions.indexOf_1(gameFeature.getName());
        if (index >= 0) {
            return true;
        } else {
            return false;
        }
   }
   virtual bool isGlExtensionDrawTexture()
   {
        this.requireInitialization();
        return this.glExtensionDrawTexture;
   }
   virtual bool isGlExtensionGPUShader100()
   {
        return this.glExtensionGPUShader100;
   }
   virtual bool isGlExtensionGPUShader4()
   {
        this.requireInitialization();
        return this.glExtensionGPUShader4;
   }
   virtual JString getGlVersion()
   {
        this.requireInitialization();
        return this.glVersion;
   }
   virtual JString getGlVersionString()
   {
        this.requireInitialization();
        return this.glVersionString;
   }
   virtual JString getGlShaderVersion()
   {
        this.requireInitialization();
        return this.glShaderVersionString;
   }
   virtual bool isGlThreedDrawTexture()
   {
        this.requireInitialization();
        return this.glThreedDrawTexture;
   }
   virtual JString getGlRenderer()
   {
        this.requireInitialization();
        return this.glRenderer;
   }
   virtual bool isVertexBufferObjectSupport()
   {
        this.requireInitialization();
        return this.vertexBufferObjectSupport;
   }
   virtual bool isTextureSizeValid(int widthAndHeight)
   {
        this.requireInitialization();
        if (this.maxTextureSize >= widthAndHeight) {
            return true;
        }
        return false;
   }
   virtual JString toString()
   {
        CommonSeps commonSeps;
        StringMaker stringBuffer;
        commonSeps = CommonSeps_getInstance();
        stringBuffer = (StringMaker { }).jinit_StringMaker_0();
        stringBuffer.append(JR_lit("GL_VERSION: "));
        stringBuffer.append(this.glVersionString);
        stringBuffer.append(JR_lit(" GL_SHADING_LANGUAGE_VERSION: "));
        stringBuffer.append(this.glShaderVersionString);
        stringBuffer.append(JR_lit(" GL_RENDERER: "));
        stringBuffer.append(this.glRenderer);
        stringBuffer.append(JR_lit(" GL_VENDOR: "));
        stringBuffer.append(this.glVendor);
        stringBuffer.append(commonSeps.NEW_LINE);
        stringBuffer.append(JR_lit(" Is Accelerated: "));
        stringBuffer.append(this.acceleratedString);
        stringBuffer.append(commonSeps.NEW_LINE);
        stringBuffer.append(JR_lit(" VBO Support: "));
        stringBuffer.appendboolean(this.isVertexBufferObjectSupport());
        stringBuffer.append(commonSeps.NEW_LINE);
        stringBuffer.append(JR_lit(" Max Texture Size: "));
        stringBuffer.appendint(this.maxTextureSize);
        stringBuffer.append(commonSeps.NEW_LINE);
        stringBuffer.append(JR_lit(" GL_EXTENSIONS: "));
        {
            JR_Frame jtry3;
            Throwable jrethrow3 = null;
            JR_push(&jtry3);
            if (setjmp(jtry3.buf) == 0) {
            Tokenizer tokenizer;
            BasicArrayList list;
            int size;
            tokenizer = (Tokenizer { }).jinit_Tokenizer_1(commonSeps.SPACE);
            list = tokenizer.getTokensFromString(this.glExtensions, (BasicArrayListD { }).jinit_BasicArrayListD_0());
            size = list.size();
            { int index; for (index = 0; index < size; index++) {
                stringBuffer.append(commonSeps.NEW_LINE);
                stringBuffer.append(this.stringUtil.toString1(list.objectArray[JR_index((void *)(list.objectArray), index)]));
            } }
            JR_pop(&jtry3);
            } else {
            Throwable jcaught3 = jtry3.exception;
            if (JR_isA(jcaught3, class(Exception))) {
            Exception e = (Exception)jcaught3;
            CommonStrings commonStrings;
            commonStrings = CommonStrings_getInstance();
            PreLogUtil_putOE(commonStrings.EXCEPTION, this, commonStrings.TOSTRING, e);
            }
            else jrethrow3 = jcaught3;
            }
            if (jrethrow3 != null) JR_throw(jrethrow3);
        }
        return stringBuffer.toString();
   }
};

OpenGLCapabilities OpenGLCapabilities_instance;

void OpenGLCapabilities_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   OpenGLCapabilities_instance = (OpenGLCapabilities { }).jinit_OpenGLCapabilities_0();
}

OpenGLCapabilities OpenGLCapabilities_getInstance()
{
        return (OpenGLCapabilities_jclinit(), OpenGLCapabilities_instance);
}


