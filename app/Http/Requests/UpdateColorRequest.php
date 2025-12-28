<?php

namespace App\Http\Requests;

use Illuminate\Foundation\Http\FormRequest;

class UpdateColorRequest extends FormRequest
{
    /**
     * Determine if the user is authorized to make this request.
     */
    public function authorize(): bool
    {
        return $this->user()->can('update', $this->route('color'));
    }

    /**
     * Get the validation rules that apply to the request.
     *
     * @return array<string, \Illuminate\Contracts\Validation\ValidationRule|array<mixed>|string>
     */
    public function rules(): array
    {
        // Lấy ID từ route
        $id = $this->route('color')->id;

        return [
            'name' => 'required|string|max:100|unique:colors,name,'.$id,
            // 'hex_code' => 'required|string|regex:/^#[0-9A-Fa-f]{6}$/|size:7|unique:colors,hex_code,'.$id,
        ];
    }

    public function messages(): array
    {
        return [
            'name.required' => 'Tên là bắt buộc',
            'name.max' => 'Tên không được dài quá 100 ký tự',
            'name.unique' => 'Tên đã tồn tại trong hệ thống',
        ];
    }
}
