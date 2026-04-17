<?php

namespace App\Http\Controllers;

use Illuminate\Http\Request;
use App\Models\Post;
use Illuminate\Support\Facades\Validator;

class PostController extends Controller
{
    /**
     * Display a listing of the resource.
     */
     public function index()
    {
        $posts = Post::where('user_id', auth()->id())->get();
    return response()->json($posts);
    }
    /**
     * Store a newly created resource in storage.
     */
    public function store(Request $request)
    {
        $validator = Validator::make($request->all(), [
            'title' => 'required|string|max:255',
            'content' => 'required|string',
        ]);

        // Se falhar, você monta seu próprio JSON
        if ($validator->fails()) {
            return response()->json([
                'status' => 'erro',
                'erros' => $validator->errors() // Retorna os erros formatados
            ], 422);
        }

        // Pega apenas os dados que foram validados
        $validatedData = $validator->validated();

            $post = Post::create([
        ...$validatedData,
        'user_id' => auth()->id()
    ]);

    return response()->json($post, 201);
    }

    /**
     * Display the specified resource.
     */
    public function show(string $id)
    {
        $post = Post::where('user_id', auth()->id())
                ->where('id', $id)
                ->first();

    if ($post) {
        return response()->json($post);
    }

    return response()->json(['message' => 'Post not found'], 404);

        
    }

    /**
     * Update the specified resource in storage.
     */
    public function update(Request $request, string $id)
    {   
         $validator = Validator::make($request->all(), [
            'title' => 'required|string|max:255',
            'content' => 'required|string',
        ]);

        if ($validator->fails()) {
            return response()->json([
                'status' => 'erro',
                'erros' => $validator->errors() 
            ], 422);
        }

        $validatedData = $validator->validated();

        $post = Post::where('user_id', auth()->id())
            ->where('id', $id)
            ->first();
        if ($post) {
            $post->update($validatedData);
            return response()->json($post);
        } else {
            return response()->json(['message' => 'Post not found'], 404);
        }
    }

    /**
     * Remove the specified resource from storage.
     */
    public function destroy(string $id)
    {
       $post = Post::where('user_id', auth()->id())
            ->where('id', $id)
            ->first();
        if ($post) {
            $post->delete();
            return response()->json(['message' => 'Post deleted']);
        } else {
            return response()->json(['message' => 'Post not found'], 404);
        }
    }
}
