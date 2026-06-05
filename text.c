#define STB_TRUETYPE_IMPLEMENTATION
#include "./src/include/stb_truetype.h"

#include <GL/glew.h>
#include <GLFW/glfw3.h>

#include <stdio.h>
#include <stdlib.h>

static const char *vs_src =
"#version 330 core\n"
"layout(location = 0) in vec2 pos;\n"
"layout(location = 1) in vec2 uv_in;\n"
"out vec2 uv;\n"
"uniform mat3x3 transform = mat3x3(\n"
"1, 0, 0,\n"
"0, 1, 0,\n"
"0, 0, 1\n"
");\n"
"void main() {\n"
"    vec3 to_ndc = transform * vec3(pos, 1.0);\n"
"    gl_Position = vec4(to_ndc.xy, 0.0, 1.0);\n"
"    uv = uv_in;\n"
"}\n";

static const char *fs_src =
"#version 330 core\n"
"in vec2 uv;\n"
"out vec4 frag;\n"
"uniform sampler2D font_tex;\n"
"void main() {\n"
"    float a = texture(font_tex, uv).r;\n"
"    frag = vec4(0.0, 0.0, 0.0, a);\n"
"}\n";

static GLuint compile_shader(GLenum type, const char *src) {
    GLuint s = glCreateShader(type);
    glShaderSource(s, 1, &src, NULL);
    glCompileShader(s);

    GLint ok;
    glGetShaderiv(s, GL_COMPILE_STATUS, &ok);
    if (!ok) {
        char log[2048];
        glGetShaderInfoLog(s, sizeof log, NULL, log);
        fprintf(stderr, "shader error: %s\n", log);
        exit(1);
    }

    return s;
}

static GLuint make_program(void) {
    GLuint vs = compile_shader(GL_VERTEX_SHADER, vs_src);
    GLuint fs = compile_shader(GL_FRAGMENT_SHADER, fs_src);

    GLuint p = glCreateProgram();
    glAttachShader(p, vs);
    glAttachShader(p, fs);
    glLinkProgram(p);

    GLint ok;
    glGetProgramiv(p, GL_LINK_STATUS, &ok);
    if (!ok) {
        char log[2048];
        glGetProgramInfoLog(p, sizeof log, NULL, log);
        fprintf(stderr, "program error: %s\n", log);
        exit(1);
    }

    glDeleteShader(vs);
    glDeleteShader(fs);

    return p;
}

static unsigned char *read_file(const char *path, size_t *size_out) {
    FILE *f = fopen(path, "rb");
    if (!f) {
        fprintf(stderr, "could not open %s\n", path);
        exit(1);
    }

    fseek(f, 0, SEEK_END);
    long size = ftell(f);
    rewind(f);

    unsigned char *data = malloc(size);
    fread(data, 1, size, f);
    fclose(f);

    *size_out = size;
    return data;
}

static void write_ppm(const char *path, int width, int height) {
    unsigned char *pixels = malloc(width * height * 3);
    glReadPixels(0, 0, width, height, GL_RGB, GL_UNSIGNED_BYTE, pixels);

    FILE *f = fopen(path, "wb");
    if (!f) {
        fprintf(stderr, "could not open %s\n", path);
        free(pixels);
        return;
    }

    fprintf(f, "P6\n%d %d\n255\n", width, height);
    for (int y = height - 1; y >= 0; y--) {
        fwrite(pixels + y * width * 3, 1, width * 3, f);
    }

    fclose(f);
    free(pixels);
}

int main(void) {
    glfwInit();

    glfwWindowHint(GLFW_CONTEXT_VERSION_MAJOR, 3);
    glfwWindowHint(GLFW_CONTEXT_VERSION_MINOR, 3);
    glfwWindowHint(GLFW_OPENGL_PROFILE, GLFW_OPENGL_CORE_PROFILE);

    GLFWwindow *win = glfwCreateWindow(800, 600, "stb_truetype single glyph", NULL, NULL);
    glfwMakeContextCurrent(win);

    glewExperimental = GL_TRUE;
    glewInit();

    GLuint program = make_program();

    size_t ttf_size;
    unsigned char *ttf = read_file("./src/res/Hack-Regular.ttf", &ttf_size);

    unsigned char bitmap[512 * 512];
    stbtt_bakedchar chars[96];

    stbtt_BakeFontBitmap(
        ttf,
        0,
        24.0f,
        bitmap,
        512,
        512,
        32,
        96,
        chars
    );

    GLuint tex;
    glGenTextures(1, &tex);
    glBindTexture(GL_TEXTURE_2D, tex);

    glPixelStorei(GL_UNPACK_ALIGNMENT, 1);

    glTexImage2D(
        GL_TEXTURE_2D,
        0,
        GL_RED,
        512,
        512,
        0,
        GL_RED,
        GL_UNSIGNED_BYTE,
        bitmap
    );

    glTexParameteri(GL_TEXTURE_2D, GL_TEXTURE_MIN_FILTER, GL_LINEAR);
    glTexParameteri(GL_TEXTURE_2D, GL_TEXTURE_MAG_FILTER, GL_LINEAR);
    glTexParameteri(GL_TEXTURE_2D, GL_TEXTURE_WRAP_S, GL_CLAMP_TO_EDGE);
    glTexParameteri(GL_TEXTURE_2D, GL_TEXTURE_WRAP_T, GL_CLAMP_TO_EDGE);

    float x = 0.0f;
    float y = 0.0f;
    stbtt_aligned_quad q;

    stbtt_GetBakedQuad(chars, 512, 512, 'A' - 32, &x, &y, &q, 1);

    float x0 = q.x0;
    float y0 = y;
    float x1 = q.x1;
    float y1 = q.y1 - q.y0 + y;

    float verts[] = {
        x0, y0, q.s0, q.t0,
        x1, y0, q.s1, q.t0,
        x1, y1, q.s1, q.t1,

        x0, y0, q.s0, q.t0,
        x1, y1, q.s1, q.t1,
        x0, y1, q.s0, q.t1,
    };

    GLuint vao, vbo;
    glGenVertexArrays(1, &vao);
    glGenBuffers(1, &vbo);

    glBindVertexArray(vao);
    glBindBuffer(GL_ARRAY_BUFFER, vbo);
    glBufferData(GL_ARRAY_BUFFER, sizeof verts, verts, GL_STATIC_DRAW);

    glVertexAttribPointer(0, 2, GL_FLOAT, GL_FALSE, 4 * sizeof(float), (void *)0);
    glEnableVertexAttribArray(0);

    glVertexAttribPointer(1, 2, GL_FLOAT, GL_FALSE, 4 * sizeof(float), (void *)(2 * sizeof(float)));
    glEnableVertexAttribArray(1);

    glEnable(GL_BLEND);
    glBlendFunc(GL_SRC_ALPHA, GL_ONE_MINUS_SRC_ALPHA);

    int wrote_frame = 0;
    while (!glfwWindowShouldClose(win)) {
        glClearColor(1, 1, 1, 1);
        glClear(GL_COLOR_BUFFER_BIT);
        int width, height;
        glfwGetFramebufferSize(win, &width, &height);
        glViewport(0, 0, width, height);

        float transform[9] = {
            2 / (float)width, 0, -1,
            0, -2 / (float)height, 1,
            0, 0, 1,
        };

        glUseProgram(program);

        glActiveTexture(GL_TEXTURE0);
        glBindTexture(GL_TEXTURE_2D, tex);

        glBindVertexArray(vao);
        glUniform1i(glGetUniformLocation(program, "font_tex"), 0);
        glUniformMatrix3fv(glGetUniformLocation(program, "transform"), 1, GL_TRUE, (const float *)&transform);
        glDrawArrays(GL_TRIANGLES, 0, 6);

        if (!wrote_frame) {
            write_ppm("frame.ppm", width, height);
            wrote_frame = 1;
        }

        glfwSwapBuffers(win);
        glfwPollEvents();
    }

    free(ttf);
    glfwTerminate();
}
